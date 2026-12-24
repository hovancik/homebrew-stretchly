# homebrew-stretchly

Homebrew [Tap](https://docs.brew.sh/Taps) for [Stretchly](https://hovancik.net/stretchly/) — the break time reminder app.

## Requirements

- macOS Ventura (13) or later

## Install

Use the full cask name to install from this tap.
[Homebrew's default `stretchly` cask](https://formulae.brew.sh/cask/stretchly) is disabled.

```sh
brew install --cask hovancik/stretchly/stretchly
```

### First launch

Stretchly is [signed ad hoc](https://github.com/hovancik/stretchly#application-signing).
If macOS says it can't verify Stretchly or its developer, continue only if you
trust this copy. In **System Settings > Privacy & Security**, choose **Open Anyway**
for Stretchly.

If **Open Anyway** is unavailable for that warning, you can remove Stretchly's
quarantine flag in Terminal.

```sh
xattr -dr com.apple.quarantine /Applications/Stretchly.app
```

For other alerts, see [Apple's guide to macOS security warnings](https://support.apple.com/en-us/102445).

## Update

Quit Stretchly before upgrading.

```sh
brew upgrade --cask hovancik/stretchly/stretchly
```

## Uninstall

```sh
brew uninstall --cask hovancik/stretchly/stretchly
brew untap hovancik/stretchly
```
