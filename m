From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clang-tools_17` undefined variable
Date: Tue, 12 Dec 2023 14:05:14 +0000
Message-ID: <273744.c1852102429@nixpkgs.nixlore.dev>
In-Reply-To: <273744@nixpkgs.nixlore.dev>
References: <273744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273744#issuecomment-1852102429
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Shouldnt `nix flake update` be enough ? I updated a few days ago

It would be enough, but llvm17 has been merged [just 5 days ago](https://github.com/nixos/nixpkgs/commits/99fa28912a521a1c6c0b699cf0c2ce03426328db/pkgs/development/compilers/llvm/17/default.nix), so you've probably run that command 6 days ago or more 👀
