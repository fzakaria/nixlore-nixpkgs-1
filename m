From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Wed, 12 Mar 2025 10:27:40 +0000
Message-ID: <386495.rc1991158358@nixpkgs.nixlore.dev>
In-Reply-To: <386495.patch.7aeac03f4002@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev> <386495.patch.7aeac03f4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#discussion_r1991158358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -1,17 +1,20 @@
> [...]
> +  libX11,
>    mesa,
>    pkg-config,
>    stdenv,
>    # Boolean flags
>    libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
>    openglSupport ? libGLSupported,
> +  useSDL3 ? true,

```suggestion
```
