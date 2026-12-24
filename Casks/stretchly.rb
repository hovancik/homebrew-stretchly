cask "stretchly" do
  arch arm: "-arm64"

  version "1.23.0"
  sha256 arm:   "6a7d22c6fa9f876a8d272aac8d064492095a20c68513f02d31e51f91b0946c41",
         intel: "74a4d67a8ca893180b3d06c49815c5491399d881edf184f83b477c60aaa5b382"

  url "https://github.com/hovancik/stretchly/releases/download/v#{version}/Stretchly-#{version}#{arch}.dmg"
  name "Stretchly"
  desc "Break time reminder app"
  homepage "https://hovancik.net/stretchly/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Stretchly.app"

  uninstall quit: "net.hovancik.stretchly"

  zap trash: [
    "~/Library/Application Support/Stretchly",
    "~/Library/Logs/Stretchly",
    "~/Library/Preferences/net.hovancik.stretchly.plist",
  ]

  caveats <<~EOS
    Stretchly is ad-hoc signed without an Apple Developer ID certificate.
    If macOS says it can't verify Stretchly or its developer, continue only
    if you trust this copy. In System Settings > Privacy & Security, choose
    "Open Anyway" for Stretchly.

    If "Open Anyway" is unavailable for that warning, you can remove
    Stretchly's quarantine flag in Terminal.
      xattr -dr com.apple.quarantine "#{appdir}/Stretchly.app"
  EOS
end
