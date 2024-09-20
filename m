From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix minor version bump
Date: Fri, 20 Sep 2024 09:02:10 +0000
Message-ID: <343187.c2363226163@nixpkgs.nixlore.dev>
In-Reply-To: <343187@nixpkgs.nixlore.dev>
References: <343187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343187#issuecomment-2363226163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343187` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  5 packages failed to build:

- nix-plugin-pijul
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  126 packages built:

- appvm
- attic-client
- attic-server
- bundix
- cabal2nix
- cached-nix-shell
- colmena
- crate2nix
- crystal2nix
- disko
- dydisnix
- fusionInventory
- harmonia
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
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
- home-manager
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- nil
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.nix_2_18 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-fast-build
- nix-fast-build.dist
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
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.debug (nixVersions.nix_2_18.debug ,nixVersions.stable.debug)
- nix.dev (nixVersions.nix_2_18.dev ,nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_18.doc ,nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_18.man ,nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.debug
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_24)
- nixVersions.latest.debug (nixVersions.nix_2_24.debug)
- nixVersions.latest.dev (nixVersions.nix_2_24.dev)
- nixVersions.latest.doc (nixVersions.nix_2_24.doc)
- nixVersions.latest.man (nixVersions.nix_2_24.man)
- nixci
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-shell
- nixpkgs-review
- nixpkgs-review.dist
- nixtract
- node2nix
- npins
- nurl
- nvfetcher
- outline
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
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- update-nix-fetchgit
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- yarn2nix
- zon2nix

Both pijul and nixStatic are not new regressions.
