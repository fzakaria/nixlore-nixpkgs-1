From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparse: move to by-name and modernize
Date: Sat, 01 Feb 2025 20:47:44 +0000
Message-ID: <378371.rc1938343009@nixpkgs.nixlore.dev>
In-Reply-To: <378371.patch.547a3ea57330@nixpkgs.nixlore.dev>
References: <378371@nixpkgs.nixlore.dev> <378371.patch.547a3ea57330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378371#discussion_r1938343009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8281,7 +8281,7 @@ with pkgs;
>  
>    snowman = qt5.callPackage ../development/tools/analysis/snowman { };
>  
> -  sparse = callPackage ../development/tools/analysis/sparse {
> +  sparse = callPackage ../by-name/sp/sparse/package.nix {
>      llvm = llvm_14;
>    };

Why not inline this?
