From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.raylib: clean & fix
Date: Sun, 27 Apr 2025 09:56:35 +0000
Message-ID: <401338.rc2062581220@nixpkgs.nixlore.dev>
In-Reply-To: <401338.patch.15cad86455bd@nixpkgs.nixlore.dev>
References: <401338@nixpkgs.nixlore.dev> <401338.patch.15cad86455bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401338#discussion_r2062581220
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
> @@ -1,35 +1,39 @@
> [...]
> +    ctypes
> +    integers
> +    libGL
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr

```suggestion
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libXinerama
    xorg.libXrandr
```
You can drop the `xorg.` and import lib individually
