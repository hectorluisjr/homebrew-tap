# homebrew-tap

Homebrew tap for [copilot-credits](https://github.com/hectorluisjr/copilot-credits) —
a macOS menu bar tracker for GitHub Copilot credit usage.

## Install

```bash
brew install --cask hectorluisjr/tap/copilot-credits
```

Then click the menu-bar item → ⚙ → set your **Allowance** (from github.com →
Billing & licensing → AI usage).

## Maintaining

When a new `vX.Y.Z` release is published in the app repo, bump `version` in
[`Casks/copilot-credits.rb`](Casks/copilot-credits.rb) to match (without the
leading `v`) and push. The build is ad-hoc signed, so `sha256 :no_check` is used
and a `postflight` step removes the Gatekeeper quarantine.
