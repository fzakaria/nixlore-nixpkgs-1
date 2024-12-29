From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 1.3.2 -> 1.4.0
Date: Sun, 29 Dec 2024 00:14:13 +0000
Message-ID: <368499.c2564564328@nixpkgs.nixlore.dev>
In-Reply-To: <368499@nixpkgs.nixlore.dev>
References: <368499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368499#issuecomment-2564564328
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368499`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- sonarr

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 183 packages failed to build:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin ,cachix.doc ,haskellPackages.cachix.bin)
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
- lix (lixVersions.latest ,lixVersions.lix_2_91 ,lixVersions.stable)
- lix.debug (lixVersions.latest.debug ,lixVersions.lix_2_91.debug ,lixVersions.stable.debug)
- lix.dev (lixVersions.latest.dev ,lixVersions.lix_2_91.dev ,lixVersions.stable.dev)
- lix.devdoc (lixVersions.latest.devdoc ,lixVersions.lix_2_91.devdoc ,lixVersions.stable.devdoc)
- lix.doc (lixVersions.latest.doc ,lixVersions.lix_2_91.doc ,lixVersions.stable.doc)
- lix.man (lixVersions.latest.man ,lixVersions.lix_2_91.man ,lixVersions.stable.man)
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
- nil
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.nix_2_24 ,nixVersions.stable)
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
- nix.debug (nixVersions.nix_2_24.debug ,nixVersions.stable.debug)
- nix.dev (nixVersions.nix_2_24.dev ,nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_24.doc ,nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_24.man ,nixVersions.stable.man)
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixVersions.git
- nixVersions.git.debug
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_25)
- nixVersions.latest.debug (nixVersions.nix_2_25.debug)
- nixVersions.latest.dev (nixVersions.nix_2_25.dev)
- nixVersions.latest.doc (nixVersions.nix_2_25.doc)
- nixVersions.latest.man (nixVersions.nix_2_25.man)
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-install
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
- nuget-to-json
- nuget-to-nix
- nurl
- nvfetcher
- outline
- prefetch-yarn-deps
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- sbomnix
- sbomnix.dist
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
- zon2nix

  :white_check_mark: 17 packages built:

- certspotter
- clightning
- lowdown (lowdown-unsandboxed)
- lowdown.dev (lowdown-unsandboxed.dev)
- lowdown.lib (lowdown-unsandboxed.lib)
- lowdown.man (lowdown-unsandboxed.man)
- nixVersions.minimum (nixVersions.nix_2_3)
- nixVersions.minimum.debug (nixVersions.nix_2_3.debug)
- nixVersions.minimum.dev (nixVersions.nix_2_3.dev)
- nixVersions.minimum.doc (nixVersions.nix_2_3.doc)
- nixVersions.minimum.man (nixVersions.nix_2_3.man)
- python312Packages.nixpkgs
- python312Packages.nixpkgs.dist
- python312Packages.pythonix
- python313Packages.nixpkgs
- python313Packages.nixpkgs.dist
- python313Packages.pythonix
