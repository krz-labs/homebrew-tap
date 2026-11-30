# Template for krz/homebrew-tap's Casks/orgstar.rb; scripts/release-mac.sh fills in the version
# and checksum. Install with:
#   brew tap krz-labs/tap && brew install --cask orgstar

cask "orgstar" do
  version "1.8.1"
  sha256 "8e0a556c25f1238530bca7afcd7b26bb7f664171a143fb560bfcfe56980e3e7f"

  url "https://files.krz.sh/orgstar/orgstar-#{version}.dmg"
  name "orgstar"
  desc "Native org-mode editor and agenda"
  auto_updates true
  homepage "https://krz.sh/apps/orgstar/"

  depends_on macos: :tahoe

  app "orgstar.app"
  binary "#{appdir}/orgstar.app/Contents/Helpers/orgstar"

  zap trash: [
    "~/.config/orgstar",
    "~/Library/Application Support/Orgstar",
    "~/Library/Preferences/sh.krz.orgstar.plist",
  ]
end
