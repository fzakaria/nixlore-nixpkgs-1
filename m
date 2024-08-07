From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Wed, 07 Aug 2024 14:06:33 +0000
Message-ID: <332752.rc1707070171@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1705891165@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1705891165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1707070171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -51,7 +51,11 @@
>    :::
>  */
>  drv:
> -{ formats, compressors }:
> +{
> +  formats,
> +  compressors,
> +  extraArgs ? "",

I want to exclude some paths but good point.
