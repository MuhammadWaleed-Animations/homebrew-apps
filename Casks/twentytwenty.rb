cask "twentytwenty" do
  version "1.1.1"
  sha256 "8d982d4904419c60e5a8055ac99f33db812c8d5013c9b4aafd1d959c47eaa2c3"

  url "https://github.com/MuhammadWaleed-Animations/twenty-twenty/releases/download/v#{version}/TwentyTwenty.zip"
  name "TwentyTwenty"
  desc "Menu bar app that enforces the 20-20-20 eye strain rule"
  homepage "https://github.com/MuhammadWaleed-Animations/twenty-twenty"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "TwentyTwenty.app"

  # App is not notarized, so clear the download quarantine flag
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TwentyTwenty.app"], must_succeed: false
  end

  uninstall quit: "local.twentytwenty.app"

  zap trash: [
    "~/Library/Preferences/local.twentytwenty.app.plist",
  ]
end
