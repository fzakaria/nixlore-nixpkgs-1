From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 2.1.0 -> 8.3.1.24090601; modernize derivation
Date: Sat, 01 Feb 2025 21:02:22 +0000
Message-ID: <374642.rc1938345371@nixpkgs.nixlore.dev>
In-Reply-To: <374642.patch.d1fb7e8474a3@nixpkgs.nixlore.dev>
References: <374642@nixpkgs.nixlore.dev> <374642.patch.d1fb7e8474a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374642#discussion_r1938345371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
> @@ -1,68 +1,64 @@
> [...]
> -
> -  nativeBuildInputs = [
> -    SDL2.dev
> +  build-system = [
>      cython_0
> +    SDL2
>      setuptools
> +    wheel

```suggestion
```
that is a false positive
