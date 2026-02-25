import SwiftUI

// MARK: - Banner state (matches design frames)
enum BannerState: String, CaseIterable, Identifiable {
    case none = "Base"
    case seattle = "Seattle"
    case weather = "Weather"
    case delayed = "Delayed"
    case la = "LA"
    var id: String { rawValue }
}

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var bannerState: BannerState = .none
    @State private var seattleBannerDismissed = false
    @State private var address = "283 Hayes Street"

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(
                address: address,
                bannerState: bannerState,
                seattleBannerDismissed: $seattleBannerDismissed,
                onStateChange: { bannerState = $0 }
            )
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            .tag(0)

            PlaceholderTab(title: "Experiences", icon: "star.fill")
                .tabItem { Label("Experiences", systemImage: "star.fill") }
                .tag(1)
            PlaceholderTab(title: "Grocery", icon: "cart.fill")
                .tabItem { Label("Grocery", systemImage: "cart.fill") }
                .tag(2)
            PlaceholderTab(title: "Alcohol", icon: "wineglass.fill")
                .tabItem { Label("Alcohol", systemImage: "wineglass.fill") }
                .tag(3)
            PlaceholderTab(title: "Gifts", icon: "gift.fill")
                .tabItem { Label("Gifts", systemImage: "gift.fill") }
                .tag(4)
        }
        .accentColor(.red)
    }
}

// MARK: - Home
struct HomeView: View {
    let address: String
    let bannerState: BannerState
    @Binding var seattleBannerDismissed: Bool
    let onStateChange: (BannerState) -> Void

    private let states = BannerState.allCases

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // State selector: tap to click through screens
                    statePicker

                    if bannerState == .none {
                        greeting
                    }
                    if shouldShowBanner {
                        bannerView
                    }
                    orderAgainSection
                    filterChips
                    Spacer(minLength: 40)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HStack(spacing: 4) {
                        Text(address)
                            .font(.subheadline.weight(.medium))
                        Image(systemName: "chevron.down")
                            .font(.caption.weight(.semibold))
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    HStack(spacing: 16) {
                        Image(systemName: "bell")
                        Image(systemName: "person.circle")
                    }
                }
            }
        }
    }

    private var shouldShowBanner: Bool {
        switch bannerState {
        case .none: return false
        case .seattle: return !seattleBannerDismissed
        case .weather, .delayed, .la: return true
        }
    }

    private var statePicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(states) { state in
                    Button {
                        onStateChange(state)
                        if state == .seattle { seattleBannerDismissed = false }
                    } label: {
                        Text(state.rawValue)
                            .font(.caption.weight(.medium))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(bannerState == state ? Color.red : Color(.systemGray5))
                            .foregroundColor(bannerState == state ? .white : .primary)
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(Color(.systemBackground))
    }

    private var greeting: some View {
        Text("Happy weekend Kevin!")
            .font(.title2.bold())
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            .padding(.top, 8)
            .padding(.bottom, 4)
    }

    @ViewBuilder
    private var bannerView: some View {
        Group {
            switch bannerState {
            case .none:
                EmptyView()
            case .seattle:
                SeattleBanner(dismiss: { seattleBannerDismissed = true })
            case .weather:
                WeatherBanner()
            case .delayed:
                DelayedBanner()
            case .la:
                LABanner()
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }

    private var orderAgainSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Order again")
                    .font(.headline)
                Image(systemName: "chevron.right")
                    .font(.caption)
            }
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(OrderAgainItem.samples) { item in
                        OrderAgainCard(item: item)
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
            }
        }
        .padding(.top, 8)
    }

    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(["Aldi", "Pho", "Chinese", "Panera Bread", "Breakfast", "Subway", "Pizza", "Healthy"], id: \.self) { name in
                    Text(name)
                        .font(.caption)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(.systemGray5))
                        .clipShape(Capsule())
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .padding(.top, 4)
    }
}

// MARK: - Banners
struct SeattleBanner: View {
    let dismiss: () -> Void
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Seattle regulatory response.")
                    .font(.subheadline.weight(.semibold))
                Text("We raised fees in response to new and ongoing regulations in Seattle. ")
                    .font(.caption)
                    + Text("Learn More.")
                    .font(.caption)
                    .underline()
                    .foregroundColor(.blue)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Spacer(minLength: 8)
            Button(action: dismiss) {
                Image(systemName: "xmark")
                    .font(.caption.weight(.bold))
            }
        }
        .padding(12)
        .background(Color(.systemGray5))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

struct WeatherBanner: View {
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "cloud.sun.fill")
                .foregroundColor(.orange)
            VStack(alignment: .leading, spacing: 4) {
                Text("Weather may impact service.")
                    .font(.subheadline.weight(.semibold))
                Text("There may be fewer stores available and slower deliveries. Thanks for your patience.")
                    .font(.caption)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .background(Color(.systemGray5))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

struct DelayedBanner: View {
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "clock.fill")
                .foregroundColor(.orange)
            VStack(alignment: .leading, spacing: 4) {
                Text("Deliveries may be delayed.")
                    .font(.subheadline.weight(.semibold))
                Text("There may be longer waits due to high demand. Thanks for your patience.")
                    .font(.caption)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .background(Color(.systemGray5))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

struct LABanner: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Always here for you, LA ❤️")
                .font(.subheadline.weight(.semibold))
            (Text("To support you, we're waiving our fees in areas where DoorDash can continue to operate. ")
                .font(.caption)
             + Text("Our support plan")
                .font(.caption)
                .underline()
                .foregroundColor(.blue))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color(.systemGray5))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

// MARK: - Order again
struct OrderAgainItem: Identifiable {
    let id = UUID()
    let name: String
    let rating: Double
    let reviewCount: Int
    let deliveryTime: String
    let promo: String?

    static let samples: [OrderAgainItem] = [
        .init(name: "Souvla", rating: 4.8, reviewCount: 2341, deliveryTime: "20–30 min", promo: "20% off, up to $5"),
        .init(name: "Inday", rating: 4.7, reviewCount: 892, deliveryTime: "25–35 min", promo: nil),
        .init(name: "Mamahuhu", rating: 4.6, reviewCount: 1203, deliveryTime: "30–40 min", promo: nil),
    ]
}

struct OrderAgainCard: View {
    let item: OrderAgainItem
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray4))
                .frame(width: 160, height: 120)
                .overlay(
                    Image(systemName: "fork.knife")
                        .font(.largeTitle)
                        .foregroundColor(.gray)
                )
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.subheadline.weight(.semibold))
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption2)
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", item.rating))
                        .font(.caption)
                    Text("(\(item.reviewCount))")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Text(item.deliveryTime)
                    .font(.caption2)
                    .foregroundColor(.secondary)
                if let promo = item.promo {
                    Text(promo)
                        .font(.caption2)
                        .foregroundColor(.red)
                }
            }
            .frame(width: 160, alignment: .leading)
        }
        .padding(8)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - Placeholder tabs
struct PlaceholderTab: View {
    let title: String
    let icon: String
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                Text(title)
                    .font(.title2)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
        }
    }
}

#Preview {
    ContentView()
}
