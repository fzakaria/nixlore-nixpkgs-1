From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grok-origin-cli: init at 2026.12.10-14-21-52-3332ebe
Date: Tue, 18 Aug 2026 13:38:51 +0000
Message-ID: <553923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553923
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260818133851.eU79shCuj7_6LWhVl6fIc91mlrxgdfgIVYXqDI844RM@z>

## Summary

Add `grok-origin-cli`, the CLI for the Origin code hosting platform. Upstream docs: https://docs.grok.com/build/agents-window/origin/cli

The package was first named `cursor-origin-cli`. Upstream now documents it under Grok Build, so the package uses the new name. The binary is still `origin`.

## Changes

- Add `pkgs/by-name/gr/grok-origin-cli/package.nix`. It installs the prebuilt binary for x86_64-linux, aarch64-linux and aarch64-darwin.
- Add `update.sh`. It reads the `stable` channel of the upstream installer.
- Package version is `2026.12.10-14-21-52-3332ebe`.

## Testing

- Built `grok-origin-cli` on x86_64-linux with `nix-build -A grok-origin-cli`.
- `versionCheckHook` passed. `./result/bin/origin --version` prints `2026.12.10-14-21-52-3332ebe`.
- Ran `update.sh`. It updated the version and all three hashes.
- Not tested on aarch64-linux or aarch64-darwin.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553923
base-commit: 209e2418d83dc5081c992bb168fac2da2bf53263
