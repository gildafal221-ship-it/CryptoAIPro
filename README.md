# CryptoAI Pro

iOS app (SwiftUI + WKWebView) that shows live public crypto market data from Binance:
prices, candlestick chart with indicators, order book, futures info, demo trading with virtual money.

> Read-only. The app places **no real orders** and is **not affiliated with Binance**.
> Analysis texts are educational, not financial advice.

## Structure

```
CryptoAIPro/
├── project.yml                  # XcodeGen config
└── CryptoAIPro/
    ├── CryptoAIProApp.swift     # @main entry
    ├── ContentView.swift
    ├── CryptoDashboard.swift    # WKWebView wrapper
    └── Resources/index.html     # the whole UI (HTML/CSS/JS)
```

## Run

```bash
brew install xcodegen
xcodegen generate
open CryptoAIPro.xcodeproj
```

Then pick a simulator or device in Xcode and press Run.
(You can also create an iOS App project in Xcode manually and drag the `CryptoAIPro/` files in.)

## Edit the UI in a browser

`Resources/index.html` is a normal web page. You can open it directly in a browser to test it.

## Notes

- Requires iOS 16+.
- Data comes from Binance public endpoints (REST + WebSocket); no API key needed.
