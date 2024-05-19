From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Sun, 19 May 2024 15:02:45 +0000
Message-ID: <311836.rc1606050254@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.0c6d2eee3c9e@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.0c6d2eee3c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1606050254
X-GitHub-Login: alyssais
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

Shouldn't this be https://github.com/llvm/llvm-project/commit/48c1364200b5649dda2f9ccbe382b0bd908b99de, the commit that actually exists in that repo?

Would be nice for the patch to have a name too, so it's obvious what it's for.
