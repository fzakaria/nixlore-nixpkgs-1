From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 14:22:12 +0000
Message-ID: <335342.c2294873561@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2294873561
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335342` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- fusionInventory

  30 packages failed to build:

- attic-client
- darwin.linux-builder
- darwin.linux-builder-x86_64
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- libnixxml
- nix-doc
- nix-plugins
- nix-serve
- nix-serve-ng
- nix-simple-deploy
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- zon2nix

  78 packages built:

- appvm
- attic-server
- bundix
- cabal2nix
- cached-nix-shell
- crate2nix
- crystal2nix
- devenv
- dydisnix
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-index
- nix-init
- nix-pin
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
- nix-template
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix.dev (nixVersions.stable.dev)
- nix.doc (nixVersions.stable.doc)
- nix.man (nixVersions.stable.man)
- nixci
- nixos-anywhere
- nixos-generators
- nixos-shell
- nixpkgs-review
- nixpkgs-review.dist
- nixtract
- node2nix
- npins
- nurl
- nvfetcher
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- sbomnix
- sbomnix.dist
- sonarr
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- update-nix-fetchgit
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- yarn2nix

I think we need to pin a few packages against older nix version. Some of them are using nix bindings.
