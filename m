From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] musl: apply patch for CVE-2025-26519
Date: Sun, 23 Feb 2025 19:32:35 +0000
Message-ID: <383518.c2677075347@nixpkgs.nixlore.dev>
In-Reply-To: <383518@nixpkgs.nixlore.dev>
References: <383518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383518#issuecomment-2677075347
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383518`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.nix_2_26.dev
- positron-bin

  :white_check_mark: 242 packages built:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- busybox-sandbox-shell
- busybox-sandbox-shell.debug
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc, haskellPackages.cachix.bin)
- colmena
- common-updater-scripts
- crate2nix
- crystal2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- getoptions
- glpi-agent
- gns3-server
- gns3-server.dist
- harmonia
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
- jetbrains.clion
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm
- jetbrains.writerside
- libnixxml
- lix (lixVersions.latest, lixVersions.lix_2_91, lixVersions.stable)
- lix.debug (lixVersions.latest.debug, lixVersions.lix_2_91.debug, lixVersions.stable.debug)
- lix.dev (lixVersions.latest.dev, lixVersions.lix_2_91.dev, lixVersions.stable.dev)
- lix.devdoc (lixVersions.latest.devdoc, lixVersions.lix_2_91.devdoc, lixVersions.stable.devdoc)
- lix.doc (lixVersions.latest.doc, lixVersions.lix_2_91.doc, lixVersions.stable.doc)
- lix.man (lixVersions.latest.man, lixVersions.lix_2_91.man, lixVersions.stable.man)
- lixStatic
- lixStatic.dev
- lixVersions.lix_2_90
- lixVersions.lix_2_90.debug
- lixVersions.lix_2_90.dev
- lixVersions.lix_2_90.devdoc
- lixVersions.lix_2_90.doc
- lixVersions.lix_2_90.man
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- musl
- musl.bin
- musl.debug
- musl.dev
- muslCross
- muslCross.bin
- muslCross.debug
- muslCross.dev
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
- nix.debug (nixVersions.latest.debug, nixVersions.nix_2_24.debug, nixVersions.stable.debug)
- nix.dev (nixVersions.latest.dev, nixVersions.nix_2_24.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.latest.doc, nixVersions.nix_2_24.doc, nixVersions.stable.doc)
- nix.man (nixVersions.latest.man, nixVersions.nix_2_24.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.debug
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.minimum (nixVersions.nix_2_3)
- nixVersions.minimum.debug (nixVersions.nix_2_3.debug)
- nixVersions.minimum.dev (nixVersions.nix_2_3.dev)
- nixVersions.minimum.doc (nixVersions.nix_2_3.doc)
- nixVersions.minimum.man (nixVersions.nix_2_3.man)
- nixVersions.nix_2_18
- nixVersions.nix_2_18.debug
- nixVersions.nix_2_18.dev
- nixVersions.nix_2_18.doc
- nixVersions.nix_2_18.man
- nixVersions.nix_2_19
- nixVersions.nix_2_19.debug
- nixVersions.nix_2_19.dev
- nixVersions.nix_2_19.doc
- nixVersions.nix_2_19.man
- nixVersions.nix_2_20
- nixVersions.nix_2_20.debug
- nixVersions.nix_2_20.dev
- nixVersions.nix_2_20.doc
- nixVersions.nix_2_20.man
- nixVersions.nix_2_21
- nixVersions.nix_2_21.debug
- nixVersions.nix_2_21.dev
- nixVersions.nix_2_21.doc
- nixVersions.nix_2_21.man
- nixVersions.nix_2_22
- nixVersions.nix_2_22.debug
- nixVersions.nix_2_22.dev
- nixVersions.nix_2_22.doc
- nixVersions.nix_2_22.man
- nixVersions.nix_2_23
- nixVersions.nix_2_23.debug
- nixVersions.nix_2_23.dev
- nixVersions.nix_2_23.doc
- nixVersions.nix_2_23.man
- nixVersions.nix_2_25
- nixVersions.nix_2_25.debug
- nixVersions.nix_2_25.dev
- nixVersions.nix_2_25.doc
- nixVersions.nix_2_25.man
- nixVersions.nix_2_26
- nixVersions.nix_2_26.devdoc
- nixVersions.nix_2_26.doc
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
- outline
- pkgsMusl.stdenv
- pkgsStatic.stdenv
- prefetch-yarn-deps
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python311Packages.nixpkgs
- python311Packages.nixpkgs.dist
- python311Packages.pythonix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nixpkgs
- python312Packages.nixpkgs.dist
- python312Packages.pythonix
- sbomnix
- sbomnix.dist
- sonarr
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
- wrangler
- yarn2nix
- zon2nix
