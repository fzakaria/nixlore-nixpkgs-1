From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keypunch: 1.0 -> 3.1
Date: Mon, 09 Sep 2024 14:57:36 +0000
Message-ID: <340766.rc1750427678@nixpkgs.nixlore.dev>
In-Reply-To: <340766.patch.4d183800f55a@nixpkgs.nixlore.dev>
References: <340766@nixpkgs.nixlore.dev> <340766.patch.4d183800f55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340766#discussion_r1750427678
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -18,19 +18,18 @@
> [...]
> +    hash = "sha256-2S5S7SvMYdEOOrF3SiwpbijsgHcSIyWEVJB41jbrn1A=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoTarball {
> -    name = "${finalAttrs.pname}-${finalAttrs.version}";
> -    inherit (finalAttrs) src;
> -    hash = "sha256-YzENAGy7zEu1dyuhme+x+gJQlE74Vw0JZvRso0vNQXs=";
> +    inherit (finalAttrs) pname version src;

Nice to see that https://github.com/NixOS/nixpkgs/pull/332975 got merged
