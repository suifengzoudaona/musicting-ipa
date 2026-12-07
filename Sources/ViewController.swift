import UIKit
import WebKit

class ViewController: UIViewController, WKNavigationDelegate {
    var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.allowsAirPlayForMediaPlayback = true

        webView = WKWebView(frame: view.bounds, configuration: config)
        webView.navigationDelegate = self
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.bounces = false
        view.addSubview(webView)

        loadContent()
    }

    private func loadContent() {
        // 优先：web 文件夹引用（保留 ZIP 站点的相对目录结构）
        if let webDir = Bundle.main.resourceURL?.appendingPathComponent("web") {
            let index = webDir.appendingPathComponent("index.html")
            if FileManager.default.fileExists(atPath: index.path) {
                webView.loadFileURL(index, allowingReadAccessTo: webDir)
                return
            }
        }
        // 兜底：资源被平铺拷贝时的单文件 index.html
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
            return
        }
        webView.loadHTMLString("<h2 style='font-family:-apple-system;padding:40px'>未找到 index.html</h2>", baseURL: nil)
    }

    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var prefersStatusBarHidden: Bool { false }
}
