From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: use llvm 14 for cuda
Date: Fri, 16 Aug 2024 01:12:12 +0000
Message-ID: <333562.rc1719171721@nixpkgs.nixlore.dev>
In-Reply-To: <333562.patch.ab66c4d9f95a@nixpkgs.nixlore.dev>
References: <333562@nixpkgs.nixlore.dev> <333562.patch.ab66c4d9f95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333562#discussion_r1719171721
X-GitHub-Login: pbsds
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

Why touch `aflplusplus`?
