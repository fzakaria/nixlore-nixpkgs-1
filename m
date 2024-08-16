From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Fri, 16 Aug 2024 01:15:56 +0000
Message-ID: <333562.rc1719173276@nixpkgs.nixlore.dev>
In-Reply-To: <333562.rc1719171721@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev> <333562.rc1719171721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#discussion_r1719173276
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1582,7 +1582,7 @@ with pkgs;
>    aflplusplus = callPackage ../tools/security/aflplusplus {
>      clang = clang_15;
>      llvm = llvm_15;
> -    llvmPackages = llvmPackages_15;
> +    llvmPackages = llvmPackages_14;

Mistake, must've accidentally changed that one when jumping through the uses of `llvmPackages` in `all-packages.nix`.
