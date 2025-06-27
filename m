From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixVersions.nix: 2.24.14 -> 2.24.15, 2.28.2 -> 2.28.4
Date: Fri, 27 Jun 2025 15:41:26 +0000
Message-ID: <420263.c3013495362@nixpkgs.nixlore.dev>
In-Reply-To: <420263@nixpkgs.nixlore.dev>
References: <420263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420263#issuecomment-3013495362
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420263`
Commit: `e18e5e9b2d7d6d4f1174da36beffeba0b2de9fc6`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 11 packages failed to build:

- devenv
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- nix-init
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- outline
- sonarr
- tests.devShellTools.nixos

  :white_check_mark: 146 packages built:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- colmena
- common-updater-scripts
- crate2nix
- crystal2nix
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- gclient2nix
- glpi-agent
- harmonia
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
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
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.latest, nixVersions.nix_2_24, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-index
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
- nix.debug (nixVersions.latest.debug, nixVersions.nix_2_24.debug, nixVersions.stable.debug)
- nix.dev (nixVersions.latest.dev, nixVersions.nix_2_24.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.latest.doc, nixVersions.nix_2_24.doc, nixVersions.stable.doc)
- nix.man (nixVersions.latest.man, nixVersions.nix_2_24.man, nixVersions.stable.man)
- nixVersions.nix_2_28
- nixVersions.nix_2_28.dev
- nixVersions.nix_2_28.doc
- nixVersions.nix_2_28.man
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
- nuget-to-json
- nuget-to-nix
- nurl
- nvfetcher
- prefetch-yarn-deps
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- sbomnix
- sbomnix.dist
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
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
- zon2nix
