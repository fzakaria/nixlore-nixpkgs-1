From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.7.1 -> 0.8.0
Date: Sat, 24 May 2025 14:49:44 +0000
Message-ID: <404884.c2906872793@nixpkgs.nixlore.dev>
In-Reply-To: <404884@nixpkgs.nixlore.dev>
References: <404884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404884#issuecomment-2906872793
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404884`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 7 packages failed to build:

- lixStatic
- lixStatic.dev
- nixStatic
- nixStatic.debug
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 211 packages built:

- appvm
- attic-client
- boca
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- chirpstack-concentratord
- colmena
- common-updater-scripts
- cpu-x
- crate2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- freac
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- glpi-agent
- hci
- hercules-ci-agent
- home-manager
- hydra
- hydra.doc
- kcl
- libcpuid
- libnixxml
- lix
- lix.debug
- lix.dev
- lix.devdoc
- lix.doc
- lix.man
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.latest.colmena
- lixPackageSets.latest.lix
- lixPackageSets.latest.lix.debug
- lixPackageSets.latest.lix.dev
- lixPackageSets.latest.lix.devdoc
- lixPackageSets.latest.lix.doc
- lixPackageSets.latest.lix.man
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-fast-build.dist
- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.lix.debug
- lixPackageSets.lix_2_90.lix.dev
- lixPackageSets.lix_2_90.lix.devdoc
- lixPackageSets.lix_2_90.lix.doc
- lixPackageSets.lix_2_90.lix.man
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nix-fast-build.dist
- lixPackageSets.lix_2_91.colmena
- lixPackageSets.lix_2_91.nix-direnv
- lixPackageSets.lix_2_91.nix-eval-jobs
- lixPackageSets.lix_2_91.nix-fast-build
- lixPackageSets.lix_2_91.nix-fast-build.dist
- lixPackageSets.lix_2_92.colmena
- lixPackageSets.lix_2_92.lix
- lixPackageSets.lix_2_92.lix.debug
- lixPackageSets.lix_2_92.lix.dev
- lixPackageSets.lix_2_92.lix.devdoc
- lixPackageSets.lix_2_92.lix.doc
- lixPackageSets.lix_2_92.lix.man
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nix-fast-build.dist
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mlv-app
- nickel
- nickel.nls
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.latest)
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python312Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python312Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python312Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.latest.dev)
- nix.doc (nixVersions.latest.doc)
- nix.man (nixVersions.latest.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.minimum
- nixVersions.minimum.debug
- nixVersions.minimum.dev
- nixVersions.minimum.doc
- nixVersions.minimum.man
- nixVersions.nix_2_24
- nixVersions.nix_2_24.debug
- nixVersions.nix_2_24.dev
- nixVersions.nix_2_24.doc
- nixVersions.nix_2_24.man
- nixVersions.nix_2_26
- nixVersions.nix_2_26.dev
- nixVersions.nix_2_26.doc
- nixVersions.nix_2_26.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixt
- nixt.dev
- nixtract
- nls
- node2nix
- npins
- nps
- nuget-to-json
- nuget-to-nix
- nurl
- nvfetcher
- omnix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nixpkgs
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python312Packages.nixpkgs.dist
- python312Packages.pythonix
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nix-prefetch-github
- python313Packages.nix-prefetch-github.dist
- python313Packages.nix-prefetch-github.man
- python313Packages.nixpkgs
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs.dist
- python313Packages.pythonix
- ragenix
- sbomnix
- sbomnix.dist
- smooth
- sus-compiler
- swiftPackages.swiftpm2nix
- terranix
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix
