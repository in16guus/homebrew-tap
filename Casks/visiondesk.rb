cask "visiondesk" do
  version "4.0.0"
  sha256 "c930d5bc2b2a9c9841b0a63441e6a7be11f57678c5521d394b8039a7f710fc18"

  url "https://github.com/in16guus/visiondesk-releases/releases/download/v#{version}/VisionDesk-#{version}.dmg",
      verified: "github.com/in16guus/visiondesk-releases/"
  name "VisionDesk"
  desc "Spatial multi-display Mac companion for Apple Vision Pro"
  homepage "https://visiondesk.future-apps.ch/"

  livecheck do
    url "https://github.com/in16guus/visiondesk-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64

  app "VisionDesk.app"

  zap trash: [
    "~/Library/Application Support/com.usamaguenedi.visiondeck.mac",
    "~/Library/Caches/com.usamaguenedi.visiondeck.mac",
    "~/Library/Preferences/com.usamaguenedi.visiondeck.mac.plist",
    "~/Library/Saved Application State/com.usamaguenedi.visiondeck.mac.savedState",
  ]
end
