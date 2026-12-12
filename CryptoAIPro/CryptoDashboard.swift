import SwiftUI
import WebKit

struct CryptoDashboard: UIViewRepresentable {

    /// HTML برنامه از فایل Resources/index.html خوانده می‌شود.
    private var html: String {
        guard let url = Bundle.main.url(forResource: "index", withExtension: "html"),
              let text = try? String(contentsOf: url, encoding: .utf8) else {
            return "<h3 style='color:#fff;font-family:sans-serif'>index.html not found</h3>"
        }
        return text
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 24/255, green: 26/255, blue: 32/255, alpha: 1)
        webView.scrollView.backgroundColor = webView.backgroundColor
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.showsVerticalScrollIndicator = false
        webView.loadHTMLString(html, baseURL: URL(string: "https://cryptoai.local"))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator() }

    final class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        private var panel: UIView?

        func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            // لینک بیرونی در پنلی داخل همین برنامه باز می‌شود
            if action.targetFrame?.isMainFrame != false,
               let url = action.request.url, url.scheme == "https", url.host != "cryptoai.local" {
                show(url, over: webView)
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }

        // لینک‌هایی که پنجرهٔ جدید می‌خواهند، در همان صفحه باز می‌شوند
        func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration,
                     for action: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
            if action.targetFrame == nil { webView.load(action.request) }
            return nil
        }

        private func show(_ url: URL, over main: WKWebView) {
            panel?.removeFromSuperview()
            let box = UIView()
            box.backgroundColor = main.backgroundColor

            let back = UIButton(type: .system)
            back.setTitle("‹ CryptoAI Pro", for: .normal)
            back.titleLabel?.font = .boldSystemFont(ofSize: 17)
            back.tintColor = UIColor(red: 252/255, green: 213/255, blue: 53/255, alpha: 1)
            back.addAction(UIAction { [weak self] _ in
                self?.panel?.removeFromSuperview()
                self?.panel = nil
            }, for: .touchUpInside)

            let site = WKWebView()
            site.uiDelegate = self
            site.allowsBackForwardNavigationGestures = true

            for v in [box, back, site] { v.translatesAutoresizingMaskIntoConstraints = false }
            main.addSubview(box)
            box.addSubview(back)
            box.addSubview(site)
            NSLayoutConstraint.activate([
                box.topAnchor.constraint(equalTo: main.topAnchor),
                box.bottomAnchor.constraint(equalTo: main.bottomAnchor),
                box.leadingAnchor.constraint(equalTo: main.leadingAnchor),
                box.trailingAnchor.constraint(equalTo: main.trailingAnchor),
                back.topAnchor.constraint(equalTo: box.safeAreaLayoutGuide.topAnchor),
                back.leadingAnchor.constraint(equalTo: box.safeAreaLayoutGuide.leadingAnchor, constant: 16),
                back.heightAnchor.constraint(equalToConstant: 44),
                site.topAnchor.constraint(equalTo: back.bottomAnchor),
                site.bottomAnchor.constraint(equalTo: box.bottomAnchor),
                site.leadingAnchor.constraint(equalTo: box.leadingAnchor),
                site.trailingAnchor.constraint(equalTo: box.trailingAnchor)
            ])
            panel = box
            site.load(URLRequest(url: url))
        }
    }
}
