From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.compiler.ghc{8107,902,92*,94*} on *-darwin
Date: Sat, 17 May 2025 14:21:56 +0000
Message-ID: <367686.c2888423906@nixpkgs.nixlore.dev>
In-Reply-To: <367686@nixpkgs.nixlore.dev>
References: <367686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367686#issuecomment-2888423906
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't `stdenv` get overridden in https://github.com/NixOS/nixpkgs/blob/606918626f7bd3ba60be60ee817c062d3c3eb3b9/pkgs/top-level/haskell-packages.nix?plain=1#L151? Like
`stdenv = if stdenv.buildPlatform.isDarwin then pkgs.llvmPackages_12.stdenv else stdenv;`
