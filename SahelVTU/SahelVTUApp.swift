import SwiftUI
import WebKit

@main
struct SahelVTUApp: App {
    var body: some Scene {
        WindowGroup { ContentView().ignoresSafeArea(.container, edges: .bottom) }
    }
}

struct ContentView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        let web = WKWebView(frame: .zero, configuration: config)
        web.customUserAgent = "SahelVtuApp/1.1 iOS"
        web.allowsBackForwardNavigationGestures = true
        web.scrollView.bounces = false
        web.load(URLRequest(url: URL(string: "https://saheldigitalniger.com/marketplace/vtu")!))
        return web
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
