# yterry/homebrew-tap

Homebrew tap for [**Seiren for macOS**](https://github.com/yterry/razer-seiren-macos) —
a macOS menu-bar voice toolkit for Razer Seiren mics: EQ, noise suppression, and
headphone monitoring, routed into OBS / Zoom / Discord.

## Install

```sh
brew tap yterry/tap
brew trust yterry/tap          # one-time: Homebrew 6 gates third-party taps
brew install --cask razer-seiren
```

Upgrade later with `brew upgrade --cask razer-seiren`.

> The `brew trust` line is a one-time approval for a third-party tap — Homebrew 6+
> requires it for any tap outside the official repos (older Homebrew ignores it
> harmlessly). Skip it and you'll see *"Refusing to load cask … from untrusted
> tap"*.

The app is **unsigned** (no paid Apple Developer ID yet), so the cask clears the
Gatekeeper quarantine flag for you — it launches with **no manual bypass**. That
gets you headphone monitoring right away; to unlock the EQ + noise suppression and
process what other apps record, open **🎙 → Voice ▸ Install Seiren FX…** once (it
asks for your password — a one-time admin prompt to install the audio device).

## Uninstall

```sh
brew uninstall --cask razer-seiren
```

This quits and removes Seiren.app, but leaves the Seiren FX audio driver and your settings in place.
To remove the driver as well, open **🎙 → Voice ▸ Uninstall Seiren FX…** in the app before you run it.

To remove the app, the driver and your settings in one step:

```sh
brew uninstall --zap --cask razer-seiren
```

`--zap` also deletes `/Library/Audio/Plug-Ins/HAL/SeirenFX.driver`, `~/Library/Application Support/seiren-mac` and `~/Library/Preferences/com.yterry.seiren-mac.plist`.
It asks for your password to delete the driver.
A deleted driver stays loaded until the audio service restarts or you restart the Mac.

## Releasing (maintainer)

After a new release of the app is published:

```sh
scripts/bump-cask.sh <version>          # fetches the release .sha256, rewrites the cask
git commit -am "razer-seiren <version>"
git push
```

The app's release CI runs this automatically when a `HOMEBREW_TAP_TOKEN` secret
(a PAT with write access to this repo) is configured.

## License

The cask metadata here is MIT-licensed, matching
[Seiren for macOS](https://github.com/yterry/razer-seiren-macos).
