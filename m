From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-04-30 -> 8.2-unstable-2024-06-13
Date: Fri, 07 Jun 2024 04:07:51 +0000
Message-ID: <316783.rc1630622200@nixpkgs.nixlore.dev>
In-Reply-To: <316783.rc1630611659@nixpkgs.nixlore.dev>
References: <316783@nixpkgs.nixlore.dev> <316783.rc1630611659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316783#discussion_r1630622200
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -2,17 +2,18 @@
> [...]
> -  pcre
> +  pcre,
> +  nix-update-script
>  }:
>  picom.overrideAttrs (previousAttrs: {
>    pname = "picom-pijulius";
> -  version = "8.2-unstable-2024-04-30";
> +  version = "Next-unstable-2024-06-06";

This comes directly from nix-update, run with the script in maintainers/scripts/update.nix
