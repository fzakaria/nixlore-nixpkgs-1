From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixVersions: update to latest release
Date: Sun, 03 Nov 2024 06:35:46 +0000
Message-ID: <352834.r2411788910@nixpkgs.nixlore.dev>
In-Reply-To: <352834@nixpkgs.nixlore.dev>
References: <352834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352834#pullrequestreview-2411788910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 352834` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  5 packages failed to build:

- nix-plugin-pijul
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  185 packages built:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin ,cachix.doc ,haskellPackages.cachix.bin)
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
- niv (niv.bin ,niv.data)
- nix (nixVersions.latest ,nixVersions.nix_2_24 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
- nix-index
- nix-init
- nix-inspect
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
- nix.debug (nixVersions.latest.debug ,nixVersions.nix_2_24.debug ,nixVersions.stable.debug)
- nix.dev (nixVersions.latest.dev ,nixVersions.nix_2_24.dev ,nixVersions.stable.dev)
- nix.doc (nixVersions.latest.doc ,nixVersions.nix_2_24.doc ,nixVersions.stable.doc)
- nix.man (nixVersions.latest.man ,nixVersions.nix_2_24.man ,nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.debug
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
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
- sonarr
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

No regressions, thanks. Sorry I was slow to review this. I guess it’s just the fallback paths left now?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
