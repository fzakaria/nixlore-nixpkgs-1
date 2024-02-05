From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.12.1 -> 0.13.1
Date: Mon, 05 Feb 2024 22:45:46 +0000
Message-ID: <286287.rc1479018629@nixpkgs.nixlore.dev>
In-Reply-To: <286287.patch.250078ceba19@nixpkgs.nixlore.dev>
References: <286287@nixpkgs.nixlore.dev> <286287.patch.250078ceba19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286287#discussion_r1479018629
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -125,39 +125,71 @@ in
> [...]
> +      proxyCachePath."frigate" = {
> +        keysZoneSize = "10m";
> +        keysZoneName = "api_cache";
> +        maxSize = "10m";
> +        inactive = "1m";
> +        levels = "1:2";
> +      };
>        # Based on https://github.com/blakeblackshear/frigate/blob/v0.12.0/docker/rootfs/usr/local/nginx/conf/nginx.conf

Outdated reference
