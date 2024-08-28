From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 28 Aug 2024 11:41:47 +0000
Message-ID: <331150.rc1734526322@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1734526322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -12,20 +13,39 @@
> [...]
> -    hash = "sha256-FzQphMhiC1g+6qmk/R1v4rq2ldy35NcaWm0RR1UlwLA=";
> +    hash = "sha256-vy7gc/pS29gphkWM/KezZxXDVsD5DV02b/72pPh2Y2c=";
>    };
>  
> +  patches = [
> +    # Backport fix for NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR
> +    # From https://github.com/Nexus-Mods/NexusMods.App/pull/1919
> +    ./patches/0001-Fixed-Alias-USE_SYSTEM_EXTRACTOR-and-NEXUSMODS_APP_U.patch

We don't need to subdirectory here
