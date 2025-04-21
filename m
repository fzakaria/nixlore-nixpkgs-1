From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_image_2_0: drop
Date: Mon, 21 Apr 2025 13:25:41 +0000
Message-ID: <400338.rc2052383244@nixpkgs.nixlore.dev>
In-Reply-To: <400338.rc2052376436@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev> <400338.rc2052376436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338#discussion_r2052383244
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
> @@ -117,7 +115,7 @@ buildPythonPackage rec {
>  
>    env =
>      {
> -      SDL_CONFIG = lib.getExe' (lib.getDev SDL2) "sdl2-config";
> +      SDL_CONFIG = lib.getExe' (lib.getDev SDL2_classic) "sdl2-config";

What do you mean? `buildInputs` also use `SDL2_classic`
