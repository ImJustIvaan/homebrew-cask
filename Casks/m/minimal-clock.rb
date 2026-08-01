cask "minimal-clock" do
  version "1.0.0"
  sha256 "1448a640725885b4ad11c758430601b0c95d276e862774b22719f97ce59da15e"

  url "https://github.com/ImJustIvaan/Minimal-Clock-Desktop/releases/download/v#{version}/MinimalClock.dmg"
  name "Minimal Clock"
  desc "Minimalist clock, timer, and countdown app for the desktop"
  homepage "https://time.ivaan.cc"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false

  app "Minimal Clock.app"

  zap trash: [
    "~/Library/Preferences/com.minimumclock.minimalClockDesktop.plist",
  ]
end
