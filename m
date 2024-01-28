From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Sun, 28 Jan 2024 05:25:02 +0000
Message-ID: <283592.rc1468753760@nixpkgs.nixlore.dev>
In-Reply-To: <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1468753760
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -1,37 +1,67 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, ncurses5
>  , enableSdl2 ? false, SDL2, SDL2_image, SDL2_sound, SDL2_mixer, SDL2_ttf
> +, darwin
>  }:
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit enableSdl2;

```suggestion
```
