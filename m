From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear: 2020.3.18 -> 2020.3.19 + clean up
Date: Wed, 08 Nov 2023 22:41:23 +0000
Message-ID: <266003.rc1387277510@nixpkgs.nixlore.dev>
In-Reply-To: <266003.patch.16b939a31b52@nixpkgs.nixlore.dev>
References: <266003@nixpkgs.nixlore.dev> <266003.patch.16b939a31b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266003#discussion_r1387277510
X-GitHub-Login: bjornfor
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

Why are you adding a space above? That's not related to the upgrade. Please remove.
