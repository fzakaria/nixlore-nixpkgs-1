From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Sat, 10 May 2025 12:58:37 +0000
Message-ID: <405753.rc2083138358@nixpkgs.nixlore.dev>
In-Reply-To: <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2083138358
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      "${sdl3-ttf}/lib/libSDL3_ttf.so",
> +      "${sdl3-image}/lib/libSDL3_image.so"
> +    '
> +    substituteInPlace sdl3/__init__.py --subst-var NIXPKGS_SDL_PATHS
> +  '';
> +
> +  build-system = [
> +    setuptools

Only `setuptools-scm` is used
```suggestion
```
