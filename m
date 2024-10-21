From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: adoption by the geospatial team
Date: Mon, 21 Oct 2024 20:27:56 +0000
Message-ID: <344941.rc1809481486@nixpkgs.nixlore.dev>
In-Reply-To: <344941.rc1789796763@nixpkgs.nixlore.dev>
References: <344941@nixpkgs.nixlore.dev> <344941.rc1789796763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344941#discussion_r1809481486
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
> @@ -106,7 +106,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      '';
>      platforms = lib.platforms.unix;
>      license = lib.licenses.lgpl3Plus;
> -    maintainers = with lib.maintainers; [ tviti ];
> +    maintainers = with lib.maintainers; teams.geospatial.members ++ [ tviti ];

Updated, and I unified all the ways of declaring maintainers.
