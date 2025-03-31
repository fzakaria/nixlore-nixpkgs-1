From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Mon, 31 Mar 2025 18:30:14 +0000
Message-ID: <394957.c2767068898@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#issuecomment-2767068898
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394957`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- zon2nix

  :white_check_mark: 182 packages built:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- chirpstack-concentratord
- colmena
- common-updater-scripts
- crate2nix
- crystal2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gcalcli
- gcalcli.dist
- git-unroll
- glpi-agent
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- hydra
- hydra.doc
- kcl
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nickel
- nickel.nls
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.nix_2_24, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-forecast
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugin-pijul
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
- nix.debug (nixForLinking.debug, nixVersions.nix_2_24.debug, nixVersions.stable.debug)
- nix.dev (nixForLinking.dev, nixVersions.nix_2_24.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.nix_2_24.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.nix_2_24.man, nixVersions.stable.man)
- nixDependencies.aws-sdk-cpp
- nixDependencies.aws-sdk-cpp-old
- nixDependencies.aws-sdk-cpp-old.dev
- nixDependencies.aws-sdk-cpp.dev
- nixDependencies.boehmgc
- nixDependencies.boehmgc.debug
- nixDependencies.boehmgc.dev
- nixDependencies.boehmgc.doc
- nixDependencies.stdenv
- nixVersions.nix_2_25
- nixVersions.nix_2_25.debug
- nixVersions.nix_2_25.dev
- nixVersions.nix_2_25.doc
- nixVersions.nix_2_25.man
- nixVersions.nix_2_27
- nixVersions.nix_2_27.dev
- nixVersions.nix_2_27.doc
- nixVersions.nix_2_27.man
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
- outline
- prefetch-yarn-deps
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sonarr
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.devShellTools.nixos
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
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
