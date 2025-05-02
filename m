From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 17:43:45 +0000
Message-ID: <386514.rc2071948675@nixpkgs.nixlore.dev>
In-Reply-To: <386514.r2812360465@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.r2812360465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071948675
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
> @@ -21,29 +20,29 @@
> [...]
> +  libportal-gtk4,
>    gsettings-desktop-schemas,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "shotwell";
> -  version = "0.32.10";
> +  version = "33.alpha";

[this is the latest tag](https://gitlab.gnome.org/GNOME/shotwell/-/tags)
