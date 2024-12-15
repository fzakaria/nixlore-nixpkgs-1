From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixVersions.nix_2_24: 2.24.10 -> 2.24.11
Date: Sun, 15 Dec 2024 19:50:45 +0000
Message-ID: <365335.c2544029154@nixpkgs.nixlore.dev>
In-Reply-To: <365335@nixpkgs.nixlore.dev>
References: <365335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365335#issuecomment-2544029154
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365335`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 4 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 112 packages built:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin ,cachix.doc)
- colmena
- common-updater-scripts
- crate2nix
- crystal2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- harmonia
- hci
- hercules-ci-agent
- home-manager
- hydra
- libnixxml
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nil
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.latest)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.debug (nixVersions.latest.debug)
- nix.dev (nixVersions.latest.dev)
- nix.doc (nixVersions.latest.doc)
- nix.man (nixVersions.latest.man)
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-install
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixt
- nixt.dev
- nixtract
- node2nix
- npins
- nuget-to-nix
- nurl
- nvfetcher
- outline
- prefetch-yarn-deps
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- sbomnix
- sbomnix.dist
- swiftPackages.swiftpm2nix
- terranix
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- yarn2nix
- zon2nix

---

build failure for `nixStatic`:
```
       >   LD     src/libstore/libnixstore.a
       >   AR     src/libstore/libnixstore.a
       > make: /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash: Argument list too long
       > make: *** [mk/lib.mk:85: src/nix/nix] Error 127
```
