From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 23 May 2024 02:28:10 +0000
Message-ID: <311836.rc1610884517@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1606050254@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1606050254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1610884517
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/default.nix b/pkgs/development/compilers/llvm/18/default.nix
> @@ -146,6 +146,11 @@ in let
>          # https://reviews.llvm.org/D51899
>          ./clang/gnu-install-dirs.patch
>          ../common/clang/add-nostdlibinc-flag.patch
> +        (fetchpatch {
> +          url = "https://github.com/llvm/llvm-project/commit/5b09e6bf5aaeb21256e86455f8d6c42d01f71b95.patch";

this is done
