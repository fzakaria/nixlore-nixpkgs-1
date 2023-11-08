From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear: 2020.3.18 -> 2020.3.19 + clean up
Date: Wed, 08 Nov 2023 22:47:06 +0000
Message-ID: <266003.rc1387281361@nixpkgs.nixlore.dev>
In-Reply-To: <266003.rc1387277510@nixpkgs.nixlore.dev>
References: <266003@nixpkgs.nixlore.dev> <266003.rc1387277510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266003#discussion_r1387281361
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
> @@ -73,7 +73,8 @@ stdenv.mkDerivation rec {
>      description = "Flight simulator";
>      maintainers = with maintainers; [ raskin ];
>      platforms = platforms.linux;
> -    hydraPlatforms = []; # disabled from hydra because it's so big
> +    hydraPlatforms = [ ]; # disabled from hydra because it's so big

yeah sorry, it's hard to fight auto-formatting, for most new files its ok, since many people use something, but for older files small things like this slip.
