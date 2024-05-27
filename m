From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.23.0 -> 1.24.0
Date: Mon, 27 May 2024 16:39:49 +0000
Message-ID: <315140.rc1616257847@nixpkgs.nixlore.dev>
In-Reply-To: <315140.patch.3c2a75098003@nixpkgs.nixlore.dev>
References: <315140@nixpkgs.nixlore.dev> <315140.patch.3c2a75098003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315140#discussion_r1616257847
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21552,7 +21552,7 @@ with pkgs;
>  
>    ispc = callPackage ../development/compilers/ispc {
>      xcode = darwin.xcode_14;
> -    llvmPackages = llvmPackages_15;
> +    llvmPackages = llvmPackages_17;

Upstream goes as far as using their own patched version of llvm:
https://github.com/ispc/ispc/blob/main/llvm_patches/17_0_disable-A-B-A-B-and-BSWAP-in-InstCombine.patch
I'm not sure how to replicate that here
