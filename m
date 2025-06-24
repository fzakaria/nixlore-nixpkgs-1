From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix: 2.28.3 -> 2.28.4, 2.29.0 -> 2.29.1, 2.24.14 -> 2.24.15
Date: Tue, 24 Jun 2025 20:24:30 +0000
Message-ID: <419603.c3001763314@nixpkgs.nixlore.dev>
In-Reply-To: <419603@nixpkgs.nixlore.dev>
References: <419603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419603#issuecomment-3001763314
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419603`
Commit: `3b3cecb403f975b5ae346b1a87a24cf973bc28eb`

---
### `x86_64-linux`

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 5 packages failed to build:

- nixStatic
- nixStatic.debug
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 170 packages built:

- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- chirpstack-concentratord
- colmena
- common-updater-scripts
- crate2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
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
- lux-cli
- mlv-app
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.latest, nixVersions.nix_2_28, nixVersions.stable)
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
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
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
- nix.dev (nixForLinking.dev, nixVersions.latest.dev, nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.latest.doc, nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.latest.man, nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixVersions.nix_2_24
- nixVersions.nix_2_24.debug
- nixVersions.nix_2_24.dev
- nixVersions.nix_2_24.doc
- nixVersions.nix_2_24.man
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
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
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.devShellTools.nixos
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---
### `aarch64-linux`

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 5 packages failed to build:

- nixStatic
- nixStatic.debug
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 169 packages built:

- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- chirpstack-concentratord
- colmena
- common-updater-scripts
- crate2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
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
- lux-cli
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.latest, nixVersions.nix_2_28, nixVersions.stable)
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
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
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
- nix.dev (nixForLinking.dev, nixVersions.latest.dev, nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.latest.doc, nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.latest.man, nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixVersions.nix_2_24
- nixVersions.nix_2_24.debug
- nixVersions.nix_2_24.dev
- nixVersions.nix_2_24.doc
- nixVersions.nix_2_24.man
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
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
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.devShellTools.nixos
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---
### `x86_64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 18 packages failed to build:

- attic-client
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- nix-du
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-inspect
- nix-plugins
- nix-serve-ng
- nix-unit
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.nix_2_24
- nixVersions.nix_2_24.dev
- nixVersions.nix_2_24.doc
- nixVersions.nix_2_24.man

  :white_check_mark: 143 packages built:

- appvm
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- colmena
- common-updater-scripts
- crate2nix
- darwin.linux-builder (darwin.linux-builder-x86_64)
- devenv
- dub-to-nix
- dydisnix
- gcalcli
- gcalcli.dist
- gclient2nix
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
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- kcl
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.latest, nixVersions.nix_2_28, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixForLinking.dev, nixVersions.latest.dev, nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.latest.doc, nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.latest.man, nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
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
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 4 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  :white_check_mark: 156 packages built:

- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- colmena
- common-updater-scripts
- crate2nix
- darwin.linux-builder
- darwin.linux-builder-x86_64
- devenv
- dub-to-nix
- dydisnix
- gcalcli
- gcalcli.dist
- gclient2nix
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
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hci.doc
- hercules-ci-agent
- home-manager
- kcl
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixForLinking, nixVersions.latest, nixVersions.nix_2_28, nixVersions.stable)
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
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixForLinking.dev, nixVersions.latest.dev, nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixForLinking.doc, nixVersions.latest.doc, nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixForLinking.man, nixVersions.latest.man, nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixVersions.nix_2_24
- nixVersions.nix_2_24.dev
- nixVersions.nix_2_24.doc
- nixVersions.nix_2_24.man
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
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
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---

Error logs: `x86_64-darwin`

nixVersions.nix_2_24
<pre>    +(/private/tmp/nix-build-nix-2.24.15.drv-1/source/tests/functional/common/vars-and-functions.sh:351) for arg in "$@"
    +(/private/tmp/nix-build-nix-2.24.15.drv-1/source/tests/functional/common/vars-and-functions.sh:352) [[ -s != \-\s ]]
    +(/private/tmp/nix-build-nix-2.24.15.drv-1/source/tests/functional/common/vars-and-functions.sh:351) for arg in "$@"
    +(/private/tmp/nix-build-nix-2.24.15.drv-1/source/tests/functional/common/vars-and-functions.sh:352) [[ beforeChange != \b\e\f\o\r\e\C\h\a\n\g\e ]]
    +(/private/tmp/nix-build-nix-2.24.15.drv-1/source/tests/functional/common/vars-and-functions.sh:388) command grep -s beforeChange
    ++(repl.sh:168) onError
    ++(/private/tmp/nix-build-nix-2.24.15.drv-1/source/tests/functional/common/vars-and-functions.sh:301) set +x
    repl.sh: test failed at:
      main in repl.sh:168
make: *** [mk/lib.mk:90: tests/functional/repl.sh.test] Error 1
make: *** Waiting for unfinished jobs....
ran test tests/functional/add.sh... [PASS]
ran test tests/functional/logging.sh... [PASS]
ran test tests/functional/misc.sh... [PASS]
ran test tests/functional/dump-db.sh... [PASS]
ran test tests/functional/brotli.sh... [PASS]
ran test tests/functional/lang.sh... [PASS]
ran test tests/functional/structured-attrs.sh... [PASS]
ran test tests/functional/shell.sh... [SKIP]
ran test tests/functional/build-dry.sh... [PASS]</pre>
