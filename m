From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Wed, 10 Jul 2024 12:34:55 +0000
Message-ID: <324822.rc1672184956@nixpkgs.nixlore.dev>
In-Reply-To: <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1672184956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> +
> +# Linked dynamic libraries.
> +, glib, fontconfig, freetype, pango, cairo, libX11, libXi, atk, nss, nspr
> +, libXcursor, libXext, libXfixes, libXrender, libXScrnSaver, libXcomposite, libxcb
> +, alsa-lib, libXdamage, libXtst, libXrandr, libxshmfence, expat, cups
> +, dbus, gtk3, gtk4, gdk-pixbuf, gcc-unwrapped, at-spi2-atk, at-spi2-core
> +, libkrb5, libdrm, libglvnd, mesa
> +, libxkbcommon, pipewire, wayland # ozone/wayland

```suggestion
, libxkbcommon, pipewire, wayland
```
