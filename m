From: "qenya" <qenya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.breezy: 3.3.10 -> 3.3.12
Date: Wed, 04 Jun 2025 14:40:31 +0000
Message-ID: <413922.c2940313277@nixpkgs.nixlore.dev>
In-Reply-To: <413922@nixpkgs.nixlore.dev>
References: <413922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413922#issuecomment-2940313277
X-GitHub-Login: qenya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413922`
Commit: `209e3c7feea4a67a41fe085c9c95e08453adffd8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hydra
- hydra.doc

  :white_check_mark: 26 packages built:

- breezy (python312Packages.breezy)
- breezy.dist (python312Packages.breezy.dist)
- cabal2nix
- devpi-client
- devpi-client.dist
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- haskellPackages.cabal2nix-unstable
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
- python312Packages.check-manifest
- python312Packages.check-manifest.dist
- python313Packages.breezy
- python313Packages.breezy.dist
- python313Packages.check-manifest
- python313Packages.check-manifest.dist
- silver-platter
- silver-platter.dist
- vcstool
- vcstool.dist

---

Error logs: `x86_64-linux`

hydra
<pre>1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (12)
yath exited with 256

Summary of Failures:

2/2 testsuite  FAIL           314.14s   (exit status 255 or signal 127 SIGinvalid)

Ok:                 1
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
