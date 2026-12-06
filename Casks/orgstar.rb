# Template for krz/homebrew-tap's Casks/orgstar.rb; scripts/release-mac.sh fills in the version
# and checksum. Install with:
#   brew tap krz-labs/tap && brew install --cask orgstar

cask "orgstar" do
  version "2.0.1"
  sha256 "7812e5d0bc0af1e75db9fe1c8d6d0410b826db3582d81d8ef86c389964d0967f"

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
