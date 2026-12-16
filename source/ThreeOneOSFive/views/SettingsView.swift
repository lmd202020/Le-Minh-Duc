import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.appLanguage) private var language
    @EnvironmentObject private var appState: AppState
    @AppStorage(AppLanguage.storageKey) private var languageCode = AppLanguage.english.rawValue

    private let blue = Color(red: 0.27, green: 0.66, blue: 1.0)
    private let panel = Color(red: 0.045, green: 0.068, blue: 0.115)

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.035, green: 0.075, blue: 0.15), Color(red: 0.012, green: 0.022, blue: 0.045), .black],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        profileCard
                        languageCard
                        deviceCard
                        supportCard
                        contactCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                    .padding(.bottom, 30)
                }
            }
            .navigationTitle("CÀI ĐẶT")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Đóng") { dismiss() }
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(blue)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private var profileCard: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 17, style: .continuous)
                    .fill(LinearGradient(colors: [blue, Color(red: 0.12, green: 0.34, blue: 0.78)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 58, height: 58)
                Text("MD")
                    .font(.system(size: 19, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 5) {
                Text("LE MINH DUC")
                    .font(.system(size: 16, weight: .heavy, design: .rounded))
                    .tracking(0.8)
                    .foregroundStyle(.white)
                Text("OGIOS  •  MINHDUC PREMIUM")
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .tracking(0.6)
                    .foregroundStyle(.white.opacity(0.55))
                Text(language.text("common.version", appVersion))
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(blue)
            }
            Spacer()
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 22))
                .foregroundStyle(Color(red: 0.28, green: 0.84, blue: 0.66))
        }
        .padding(17)
        .premiumSettingsCard(blue: blue, panel: panel)
    }

    private var languageCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            settingsHeading("NGÔN NGỮ", subtitle: language.text("settings.language"), icon: "globe")
            Picker(language.text("settings.language"), selection: $languageCode) {
                ForEach(AppLanguage.allCases) { option in
                    Text(option.displayName).tag(option.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .labelsHidden()
            .tint(blue)
        }
        .padding(16)
        .premiumSettingsCard(blue: blue, panel: panel)
    }

    private var deviceCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            settingsHeading(language.text("common.device").uppercased(), subtitle: "THÔNG TIN THIẾT BỊ", icon: "iphone")
            settingsValueRow(language.text("dashboard.hardware_model"), value: AppInfo.displayMachineName)
            Rectangle().fill(Color.white.opacity(0.07)).frame(height: 1)
            settingsValueRow(language.text("settings.ios_version"), value: "\(AppInfo.osVersion) (\(AppInfo.osBuild))")
        }
        .padding(16)
        .premiumSettingsCard(blue: blue, panel: panel)
    }

    private var supportCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            settingsHeading(language.text("settings.verified_versions"), subtitle: "TRẠNG THÁI TƯƠNG THÍCH", icon: "checkmark.shield")
            HStack {
                Text(language.text("settings.current_version"))
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
                Spacer()
                Text(language.text(appState.isSupported ? "settings.supported" : "settings.unsupported"))
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(appState.isSupported ? Color.green : Color.red)
            }
            settingsValueRow("iOS 17", value: ExploitSupportPolicy.verifiedIOS17Range)
            settingsValueRow("iOS 18", value: ExploitSupportPolicy.verifiedIOS18Range)
            settingsValueRow("iOS 26", value: ExploitSupportPolicy.verifiedIOS26Range)
            VStack(alignment: .leading, spacing: 7) {
                Text("iOS 27.0")
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
                ForEach(ExploitSupportPolicy.verifiedIOS27Builds, id: \.self) { build in
                    Text(build)
                        .font(.system(size: 10, weight: .medium, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
            Text(language.text("settings.supported_versions_footer"))
                .font(.system(size: 10, weight: .regular, design: .rounded))
                .foregroundStyle(.white.opacity(0.45))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .premiumSettingsCard(blue: blue, panel: panel)
    }

    private var contactCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            settingsHeading("HỖ TRỢ & LIÊN HỆ", subtitle: "KẾT NỐI VỚI QUẢN TRỊ VIÊN", icon: "message")
            Button {
                guard let url = URL(string: "https://zalo.me/0358648824") else { return }
                UIApplication.shared.open(url)
            } label: {
                HStack(spacing: 12) {
                    Image(systemName: "message.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(blue)
                        .frame(width: 42, height: 42)
                        .background(blue.opacity(0.13), in: RoundedRectangle(cornerRadius: 13, style: .continuous))
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Zalo Admin MinhDuc")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Text("0358648824")
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.opacity(0.5))
                    }
                    Spacer()
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(blue)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .premiumSettingsCard(blue: blue, panel: panel)
    }

    private func settingsHeading(_ title: String, subtitle: String, icon: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(blue)
                .frame(width: 32, height: 32)
                .background(blue.opacity(0.13), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .tracking(0.5)
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 9, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.45))
            }
            Spacer()
        }
    }

    private func settingsValueRow(_ title: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title)
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundStyle(.white.opacity(0.58))
            Spacer(minLength: 8)
            Text(value)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.9))
                .multilineTextAlignment(.trailing)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "AppReleaseDisplayVersion") as? String
            ?? Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
            ?? "1.0"
    }
}

private struct PremiumSettingsCard: ViewModifier {
    let blue: Color
    let panel: Color

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: 21, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [panel.opacity(0.98), panel.opacity(0.72)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 21, style: .continuous)
                            .stroke(Color.white.opacity(0.075), lineWidth: 1)
                    }
                    .shadow(color: blue.opacity(0.07), radius: 16, x: 0, y: 8)
            }
    }
}

private extension View {
    func premiumSettingsCard(blue: Color, panel: Color) -> some View {
        modifier(PremiumSettingsCard(blue: blue, panel: panel))
    }
}
