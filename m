From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Fri, 23 Aug 2024 10:34:30 +0000
Message-ID: <335342.c2306805264@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2306805264
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335342` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  4 packages failed to build:

- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man

  92 packages built:

- appvm
- attic-client
- attic-server
- bundix
- cabal2nix
- cached-nix-shell
- common-updater-scripts
- crate2nix
- crystal2nix
- devenv
- disko
- dub-to-nix
- dydisnix
- fusionInventory
- libnixxml
- lua51Packages.luarocks-nix
- lua52Packages.luarocks-nix
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- nim_lk
- niv (niv.bin ,niv.data)
- nix
- nix-binary-cache
- nix-bundle
- nix-direnv
- nix-doc
- nix-du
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
- nix-template
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix.debug
- nix.dev
- nix.doc
- nix.man
- nixci
- nixos-anywhere
- nixos-generators
- nixos-rebuild
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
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
- swiftPackages.swiftpm2nix
- terranix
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

nixStatic is also broken on master for aarch64-linux. Will have a look at the error and decide to either fix or mark it as broken.
