From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvs: fix build with clang 16
Date: Sat, 04 Nov 2023 21:44:59 +0000
Message-ID: <265489.c1793562346@nixpkgs.nixlore.dev>
In-Reply-To: <265489@nixpkgs.nixlore.dev>
References: <265489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265489#issuecomment-1793562346
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265489` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cvs-fast-export

  13 packages built:

- cabal2nix
- cvs
- cvs2svn
- cvs2svn.dist
- cvsps
- cvsq
- dep2nix
- haskellPackages.cabal2nix-unstable
- luarocks-packages-updater
- nix-prefetch-cvs
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
