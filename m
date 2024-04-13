From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Sat, 13 Apr 2024 08:39:22 +0000
Message-ID: <291705.rc1563872086@nixpkgs.nixlore.dev>
In-Reply-To: <291705.rc1560047719@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev> <291705.rc1560047719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#discussion_r1563872086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -20,17 +20,17 @@
>  , stdenv
>    # Options:
>  , cudaSupport ? config.cudaSupport
> -, cudaPackagesGoogle
> +, cudaPackages

I agree, maybe we should do that in a separate PR (if we do it at all).
