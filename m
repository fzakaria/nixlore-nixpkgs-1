From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.37 -> 0.4.40
Date: Mon, 17 Jun 2024 12:02:00 +0000
Message-ID: <312342.c2173209964@nixpkgs.nixlore.dev>
In-Reply-To: <312342@nixpkgs.nixlore.dev>
References: <312342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312342#issuecomment-2173209964
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312342` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  30 packages failed to build:

- aba
- catppuccin-sddm
- celeste
- cosmic-applets
- cosmic-applibrary
- cosmic-bg
- cosmic-design-demo
- cosmic-edit
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-launcher
- cosmic-notifications
- cosmic-panel
- cosmic-randr
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- dogdns
- dogdns.man
- find-billy
- hydra_unstable
- just
- just.doc
- just.man
- kabeljau
- ssh-openpgp-auth
- sshd-openpgp-auth

  171 packages built:

- appvm
- attic-client
- attic-server
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin ,cachix.doc ,haskellPackages.cachix.bin)
- colmena
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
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
- haskellPackages.hercules-ci-agent.data
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.data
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
- hercules-ci-agent.data
- home-manager
- libnixxml
- lix (lixVersions.latest ,lixVersions.lix_2_90 ,lixVersions.stable)
- lix.debug (lixVersions.latest.debug ,lixVersions.lix_2_90.debug ,lixVersions.stable.debug)
- lix.dev (lixVersions.latest.dev ,lixVersions.lix_2_90.dev ,lixVersions.stable.dev)
- lix.doc (lixVersions.latest.doc ,lixVersions.lix_2_90.doc ,lixVersions.stable.doc)
- lix.man (lixVersions.latest.man ,lixVersions.lix_2_90.man ,lixVersions.stable.man)
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- mdbook
- mdbook-cmdrun
- nil
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.nix_2_18 ,nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
- nix-eval-jobs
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
- nix-serve
- nix-serve-ng
- nix-simple-deploy
- nix-template
- nix-unit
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
- nixVersions.latest (nixVersions.nix_2_22)
- nixVersions.latest.debug (nixVersions.nix_2_22.debug)
- nixVersions.latest.dev (nixVersions.nix_2_22.dev)
- nixVersions.latest.doc (nixVersions.nix_2_22.doc)
- nixVersions.latest.man (nixVersions.nix_2_22.man)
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
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-hammering
- nixpkgs-review
- nixpkgs-review.dist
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
- swiftpm2nix
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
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
- yarn2nix
- zon2nix
