cask "prayer-times" do
  version "1.1.0"
  sha256 "178d46e7fbd3598c6c201d68ca1127cc18d5c8d678c03b8de0b6b38901fb6f76"

  url "https://github.com/lutfullahkabalak/prayer-times-for-mac/releases/download/v#{version}/PrayerTimes-#{version}.zip"
  name "Prayer Times"
  desc "Menu bar prayer times using Diyanet data"
  homepage "https://lutfullahkabalak.github.io/prayer-times-for-mac/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "PrayerTimes.app"

  zap trash: [
    "~/Library/Containers/com.lutfullahkabalak.prayertimes",
    "~/Library/Preferences/com.lutfullahkabalak.prayertimes.plist",
  ]
end
