From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.23.0 -> 1.24.0
Date: Mon, 27 May 2024 19:34:20 +0000
Message-ID: <315140.rc1616346218@nixpkgs.nixlore.dev>
In-Reply-To: <315140.rc1616257847@nixpkgs.nixlore.dev>
References: <315140@nixpkgs.nixlore.dev> <315140.rc1616257847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315140#discussion_r1616346218
X-GitHub-Login: athas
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

Since "# This patch is needed for ISPC for Xe only", let's just hope to get away with the stock LLVM until the intersection of Xe and ISPC users start complaining.
