From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Sun, 16 Feb 2025 14:11:08 +0000
Message-ID: <374273.rc1957336111@nixpkgs.nixlore.dev>
In-Reply-To: <374273.rc1957315491@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev> <374273.rc1957315491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273#discussion_r1957336111
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -20,7 +28,7 @@ let
>    # Make a package containing launchers with the correct envirenment, instead of
>    # setting it with systemd services, so that the user can also use them without
>    # troubles
> -  launchers = pkgs.stdenv.mkDerivation rec {
> +  launchers = pkgs.stdenv.mkDerivation {

Thx, addressed in 16fda46db7f39b608388a222f4072708c80eca28
