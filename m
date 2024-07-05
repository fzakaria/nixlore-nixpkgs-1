From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.llvm: use libcxx under llvm platform
Date: Fri, 05 Jul 2024 21:51:24 +0000
Message-ID: <324489.c2211449404@nixpkgs.nixlore.dev>
In-Reply-To: <324489@nixpkgs.nixlore.dev>
References: <324489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324489#issuecomment-2211449404
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as this PR is not needed. We should make a PR in the future to move around how some of the libc++ stuff works so we don't have to resolve to doing
https://github.com/NixOS/nixpkgs/blob/839484848acade28b4388a30b5bfb6eb41c781da/pkgs/development/compilers/rust/1_78.nix#L40-L58
In rust and possibly other packages.
