From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: overriding (overrideCabal) of derivation with preselected output doesn't work
Date: Tue, 31 Dec 2024 21:12:52 +0000
Message-ID: <369783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369783
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g.

```console
> let pkgs = import ./. {}; in with pkgs.pkgsCross.armv7l-hf-multiplatform;  haskell.lib.compose.overrideCabal { enableSeparateBinOutput = false; } haskellPackages.nixfmt.bin
error: attribute 'override' missing, at /home/lukas/src/nix/nixpkgs/pkgs/development/haskell-modules/lib/compose.nix:41:6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369783
