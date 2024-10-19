From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viewnior: switch to gtk3 PR
Date: Sat, 19 Oct 2024 17:26:54 +0000
Message-ID: <349819.rc1807432558@nixpkgs.nixlore.dev>
In-Reply-To: <349819.patch.e547a1fe90d2@nixpkgs.nixlore.dev>
References: <349819@nixpkgs.nixlore.dev> <349819.patch.e547a1fe90d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349819#discussion_r1807432558
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
> @@ -1,15 +1,17 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, meson, ninja, pkg-config, desktop-file-utils, gtk3, libpng, exiv2, lcms
>  , intltool, gettext, shared-mime-info, glib, gdk-pixbuf, perl}:
>  
>  stdenv.mkDerivation rec {
> -  pname = "viewnior";
> -  version = "1.8";
> +  pname = "viewnior-gtk3";
> +  version = "unstable-2021-08-25";

```suggestion
  version = "1.8-unstable-2021-08-25";
```
