From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: 1.8.9-2-20230920 -> 1.8.9-3-20240619
Date: Mon, 24 Jun 2024 08:30:44 +0000
Message-ID: <262323.rc1650573224@nixpkgs.nixlore.dev>
In-Reply-To: <262323.rc1649878986@nixpkgs.nixlore.dev>
References: <262323@nixpkgs.nixlore.dev> <262323.rc1649878986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262323#discussion_r1650573224
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -128,7 +185,7 @@ stdenv.mkDerivation rec {
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ];
>      maintainers = [ maintainers.sheepforce ];
> -    hydraPlatforms = [];
> +    hydraPlatforms = [ ];

See here for the reason: https://github.com/NixOS/nixpkgs/pull/190511
