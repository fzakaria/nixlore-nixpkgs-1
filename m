From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 05:34:21 +0000
Message-ID: <263082.rc1371175491@nixpkgs.nixlore.dev>
In-Reply-To: <263082.rc1371172602@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.rc1371172602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1371175491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9510,7 +9510,7 @@ with pkgs;
>  
>    ised = callPackage ../tools/misc/ised { };
>  
> -  isl = isl_0_20;
> +  isl = __splicedPackages.isl_0_20;

9c46b1a6517b
