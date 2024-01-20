From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-term: unstable-2023-12-26 -> 0-unstable-2024-01-19
Date: Sat, 20 Jan 2024 20:03:31 +0000
Message-ID: <281864.rc1460641453@nixpkgs.nixlore.dev>
In-Reply-To: <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev> <281864.patch.2183dc904c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864#discussion_r1460641453
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -49,18 +49,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +     fontconfig
> +     freetype
> +     libglvnd
> +     libinput
> +     libxkbcommon
> +     vulkan-loader
> +     wayland
> +     xorg.libX11

```suggestion
    fontconfig
    freetype
    libglvnd
    libinput
    libxkbcommon
    vulkan-loader
    wayland
    xorg.libX11
```
