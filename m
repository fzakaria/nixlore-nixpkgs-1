From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 20:03:40 +0000
Message-ID: <400938.rc2112656363@nixpkgs.nixlore.dev>
In-Reply-To: <400938.rc2112562264@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev> <400938.rc2112562264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#discussion_r2112656363
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xow_dongle-firmware/package.nix b/pkgs/by-name/xo/xow_dongle-firmware/package.nix
> @@ -4,36 +4,48 @@
> [...]
> -  version = "2017-07";
> +  version = "0-unstable-2025-04-22";
>  
> -  dontConfigure = true;
> -  dontBuild = true;
> -
> -  src = fetchurl {
> +  xow_dongle = fetchurl {

i think I was able to figure it out, thanks
