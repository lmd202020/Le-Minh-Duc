 import SwiftUI

// ═══════════════════════════════════════════════════════════════
// MARK: - MAIN TAB VIEW (3 tabs: HOME / PATCH / ADMIN)
// ═══════════════════════════════════════════════════════════════

struct MainTabView: View {
    @EnvironmentObject private var appState: AppState
    @EnvironmentObject private var licenseManager: LicenseManager
    @State private var selectedTab: MainTab = .home

    private let accent = Color(red: 0.64, green: 0.43, blue: 1.0)
    private let page = Color(red: 0.025, green: 0.022, blue: 0.038)

    var body: some View {
        ZStack(alignment: .top) {
            LinearGradient(
                colors: [Color(red: 0.12, green: 0.075, blue: 0.20), page, Color.black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                appHeader

                Group {
                    switch selectedTab {
                    case .home:
                        HomeTabView()
                    case .patch:
                        PatchTabView()
                    case .admin:
                        AdminTabView()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .id(selectedTab)
                .transition(.opacity)

                tabBar
            }

            if let ann = licenseManager.announcement {
                AnnouncementBanner(announcement: ann)
                    .padding(.top, 58)
                    .zIndex(100)
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .preferredColorScheme(.dark)
        .animation(.easeInOut(duration: 0.22), value: selectedTab)
        .animation(.easeInOut(duration: 0.22), value: licenseManager.announcement != nil)
    }

    private var appHeader: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [accent, Color(red: 0.34, green: 0.20, blue: 0.58)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 43, height: 43)
                    .shadow(color: accent.opacity(0.28), radius: 12, y: 5)

                Image(systemName: "bolt.fill")
                    .font(.system(size: 19, weight: .black))
                    .foregroundStyle(.white)
            }

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text("NEXORA")
                        .font(.system(size: 15, weight: .heavy, design: .rounded))
                        .tracking(1.1)
                        .foregroundStyle(.white)

                    Text("PRO")
                        .font(.system(size: 8, weight: .black, design: .rounded))
                        .tracking(0.7)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(accent.gradient, in: Capsule())
                }

                Text("NEXORA SYSTEMS  /  \(selectedTab.subtitle)")
                    .font(.system(size: 9, weight: .semibold, design: .rounded))
                    .tracking(0.8)
                    .foregroundStyle(Color.white.opacity(0.55))
                    .lineLimit(1)
            }

            Spacer(minLength: 8)
            NotificationBellButton()
        }
        .padding(.horizontal, 18)
        .padding(.top, 9)
        .padding(.bottom, 12)
        .background {
            page.opacity(0.88)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(Color.white.opacity(0.07))
                        .frame(height: 1)
                }
        }
    }

    private var tabBar: some View {
        HStack(spacing: 7) {
            ForEach(MainTab.allCases) { tab in
                let isSelected = selectedTab == tab
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = tab
                    }
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: isSelected ? tab.iconFilled : tab.icon)
                            .font(.system(size: 16, weight: .semibold))
                        Text(tab.title)
                            .font(.system(size: 10, weight: .bold, design: .rounded))
                            .tracking(0.7)
                    }
                    .foregroundStyle(isSelected ? .white : Color.white.opacity(0.48))
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background {
                        if isSelected {
                            RoundedRectangle(cornerRadius: 15, style: .continuous)
                                .fill(
                                    LinearGradient(
                                        colors: [accent.opacity(0.38), accent.opacity(0.10)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .overlay {
                                    RoundedRectangle(cornerRadius: 15, style: .continuous)
                                        .stroke(accent.opacity(0.45), lineWidth: 1)
                                }
                        }
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(7)
        .background {
            RoundedRectangle(cornerRadius: 21, style: .continuous)
                .fill(Color(red: 0.055, green: 0.045, blue: 0.075).opacity(0.98))
                .overlay {
                    RoundedRectangle(cornerRadius: 21, style: .continuous)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                }
        }
        .padding(.horizontal, 16)
        .padding(.top, 9)
        .padding(.bottom, 5)
        .background(page.opacity(0.96))
    }
}

enum MainTab: String, CaseIterable, Identifiable {
    case home, patch, admin

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home:  return "HOME"
        case .patch: return "PATCH"
        case .admin: return "ADMIN"
        }
    }

    var subtitle: String {
        switch self {
        case .home:  return "DASHBOARD"
        case .patch: return "PATCH CONTROL"
        case .admin: return "ADMIN PANEL"
        }
    }

    var icon: String {
        switch self {
        case .home:  return "house"
        case .patch: return "bolt"
        case .admin: return "person.crop.circle"
        }
    }

    var iconFilled: String {
        switch self {
        case .home:  return "house.fill"
        case .patch: return "bolt.fill"
        case .admin: return "person.crop.circle.fill"
        }
    }
}

// ═══════════════════════════════════════════════════════════════
// MARK: - ANNOUNCEMENT BANNER (GIAO DIỆN THÔNG BÁO)
// ═══════════════════════════════════════════════════════════════

struct AnnouncementBanner: View {
    let announcement: Announcement
    @State private var isDismissed = false
    
    var body: some View {
        if !isDismissed {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "bell.badge.fill")
                        .foregroundStyle(announcement.isUrgent ? .red : ProTheme.gold)
                    
                    Text(announcement.title)
                        .font(.system(size: 12, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    
                    Spacer()
                    
                    Button {
                        withAnimation { isDismissed = true }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 16))
                            .foregroundStyle(.white.opacity(0.4))
                    }
                }
                
                Text(announcement.message)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(.white.opacity(0.85))
                    .fixedSize(horizontal: false, vertical: true)
                
                Text(announcement.date)
                    .font(.system(size: 9, weight: .semibold, design: .rounded))
                    .foregroundStyle(ProTheme.gold.opacity(0.8))
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color.black.opacity(0.88))
                    .shadow(color: .black.opacity(0.6), radius: 10, y: 5)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(announcement.isUrgent ? Color.red.opacity(0.6) : ProTheme.gold.opacity(0.4), lineWidth: 1.2)
            )
            .padding(.horizontal, 18)
        }
    }
}
