From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Sun, 06 Oct 2024 23:14:26 +0000
Message-ID: <346945.c2395625053@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2395625053
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 346945` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- clightning

  13 packages failed to build:

- libnixxml
- nix-du
- nix-plugin-pijul
- nix-serve-ng
- nixtract
- sbomnix
- sbomnix.dist
- update-python-libraries
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- zon2nix

  152 packages built:

- appvm
- attic-client
- attic-server
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin ,cachix.doc)
- certspotter
- colmena
- common-updater-scripts
- crate2nix
- crystal2nix
- devenv
- dub-to-nix
- dydisnix
- harmonia
- hci
- hci.doc
- hercules-ci-agent
- home-manager
- lix
- lix.dev
- lix.devdoc
- lix.doc
- lix.man
- lixVersions.lix_2_90
- lixVersions.lix_2_90.dev
- lixVersions.lix_2_90.devdoc
- lixVersions.lix_2_90.doc
- lixVersions.lix_2_90.man
- lowdown
- lowdown-unsandboxed
- lowdown-unsandboxed.dev
- lowdown-unsandboxed.lib
- lowdown-unsandboxed.man
- lowdown.dev
- lowdown.lib
- lowdown.man
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nil
- nim_lk
- niv (niv.bin ,niv.data)
- nix (nixVersions.nix_2_18)
- nix-bundle
- nix-direnv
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
- nix-template
- nix-unit
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_18.dev)
- nix.doc (nixVersions.nix_2_18.doc)
- nix.man (nixVersions.nix_2_18.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man
- nixVersions.minimum
- nixVersions.minimum.dev
- nixVersions.minimum.doc
- nixVersions.minimum.man
- nixVersions.nix_2_19
- nixVersions.nix_2_19.dev
- nixVersions.nix_2_19.doc
- nixVersions.nix_2_19.man
- nixVersions.nix_2_20
- nixVersions.nix_2_20.dev
- nixVersions.nix_2_20.doc
- nixVersions.nix_2_20.man
- nixVersions.nix_2_21
- nixVersions.nix_2_21.dev
- nixVersions.nix_2_21.doc
- nixVersions.nix_2_21.man
- nixVersions.nix_2_22
- nixVersions.nix_2_22.dev
- nixVersions.nix_2_22.doc
- nixVersions.nix_2_22.man
- nixVersions.nix_2_23
- nixVersions.nix_2_23.dev
- nixVersions.nix_2_23.doc
- nixVersions.nix_2_23.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixt
- nixt.dev
- node2nix
- npins
- nuget-to-nix
- nurl
- nvfetcher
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
- sonarr
- swiftPackages.swiftpm2nix
- terranix
- typescript-language-server
- update-nix-fetchgit
- vimPluginsUpdater
- wp4nix
- yarn2nix

I believe the failures are pre‐existing.
