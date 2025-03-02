From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear: 2020.3.19 -> 2024.1.1
Date: Sun, 02 Mar 2025 09:24:40 +0000
Message-ID: <386331.rc1976580234@nixpkgs.nixlore.dev>
In-Reply-To: <386331.patch.79049ef75917@nixpkgs.nixlore.dev>
References: <386331@nixpkgs.nixlore.dev> <386331.patch.79049ef75917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386331#discussion_r1976580234
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
> @@ -28,41 +28,42 @@
> [...]
> +      cp ${src}/* -a "$out/share/FlightGear/"
>      '';
>    };
>  in
>  stdenv.mkDerivation rec {
>    pname = "flightgear";
> -  # inheriting data for `nix-prefetch-url -A pkgs.flightgear.data.src`
> -  inherit version data;

A comment in the git commit message explaining why `nix-prefetch-url -A pkgs.flightgear.data.src` isn't useful/needed anymore?
