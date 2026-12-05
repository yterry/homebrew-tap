# Homebrew cask for Seiren (macOS) — https://github.com/yterry/razer-seiren-macos
#
#   brew tap yterry/tap
#   brew install --cask razer-seiren
#
# Releases from v1.1.0 on are signed with a Developer ID and notarized, so
# Gatekeeper opens them with no bypass and no cask workarounds.
#
# On each upstream release, run `scripts/bump-cask.sh <version>` (it fetches the
# published .sha256 and rewrites `version` + `sha256`), then commit and push.
cask "razer-seiren" do
  version "1.5.0"
  sha256 "db06570b12c10ae922415eb2818c34734cae848006024cfd71fac2bb44979133"

  url "https://github.com/yterry/razer-seiren-macos/releases/download/v#{version}/Seiren-#{version}.zip"
  name "Seiren"
  desc "Voice and lighting toolkit for Razer Seiren mics"
  homepage "https://github.com/yterry/razer-seiren-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :ventura # minimum; matches LSMinimumSystemVersion 13.0

  app "Seiren.app"

  uninstall quit: "com.yterry.seiren-mac"

  zap delete: "/Library/Audio/Plug-Ins/HAL/SeirenFX.driver",
      trash:  [
        "~/Library/Application Support/seiren-mac",
        "~/Library/Preferences/com.yterry.seiren-mac.plist",
      ]

  caveats <<~EOS
    Seiren runs in the menu bar. Open it from /Applications, then click the microphone icon.
    Uninstalling leaves the Seiren FX audio driver in place. Remove it first from the app's menu (Voice > Uninstall Seiren FX...), or uninstall with --zap.
  EOS
end
