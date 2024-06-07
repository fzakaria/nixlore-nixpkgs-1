From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 17:38:01 +0000
Message-ID: <317861.rc1631513791@nixpkgs.nixlore.dev>
In-Reply-To: <317861.rc1631444144@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.rc1631444144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1631513791
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      for file in ../doc/langref/*.zig; do
>        stage3/bin/zig run ../tools/doctest.zig -- --zig $PWD/stage3/bin/zig --cache-root cache-root -i "$file" -o "codedir/$(basename "$file").out"
> +      cp "$file" codedir/

Got as far as `./doc/langref.html.in:2878:14: error: unable to open 'handle_error_with_catch_block.zig.out': FileNotFound`. I think this next build I try might work.
