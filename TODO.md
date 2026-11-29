Prefix: ASTG
Next: 2
### ASTG-1 · P3 · Terminal version output omits the owned maintainer footer

- **Area:** Owned-tool CLI
- **Where:** `crates/cli/src/owned.footer`; `crates/cli/tests/owned_help_test.rs`; `3ebcfdd3b3c9`; https://github.com/joshuarli/usr/blob/d90ae42ca55055ff4a665b861168ac77ee87feb9/dotfiles/base/.agents/standards/design-cli.md#owned-tools
- **Problem:** The provenance-verified macOS installation returned success for `ast-grep --version` with stdout on a pseudoterminal. Its version response lacked the exact owned maintainer line. The redirected response also had no footer. Terminal version output is a support discovery path.
- **Recommendation:** Recheck the current built commands. Share the primary-help footer with the terminal version path. Add a PTY assertion for one exact footer and a redirected-output regression assertion. Preserve machine version and protocol output, existing version selectors, and other meanings of -v.
- **Fix with:** none
- **Effort:** S
