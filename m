From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Wed, 15 May 2024 00:32:01 +0000
Message-ID: <311777.rc1600808159@nixpkgs.nixlore.dev>
In-Reply-To: <311777.patch.e49098e99d69@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.patch.e49098e99d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1600808159
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
> @@ -0,0 +1,21 @@
> +--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800

Apologies if I'm missing something obvious: do these two patch files need to be specified in `llvm/16/default.nix`?

https://github.com/NixOS/nixpkgs/blob/e58c6b2579f01721118025823a14379c87e00eda/pkgs/development/compilers/llvm/16/default.nix#L363-L401
