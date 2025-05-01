From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Thu, 01 May 2025 01:53:58 +0000
Message-ID: <386514.rc2069761910@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2067518174@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2067518174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2069761910
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gnome-session/${lib.versions.major finalAttrs.version}/gnome-session-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-Vq6caOSZlXk+sglrzcRTOxEWaeHlTItuCx2VL2peinA=";
> +    hash = "sha256-3ZCfvFsizb2y/E3xpH140bWUPMxeYeaiChhGJGNHxBc=";

Resolved in https://github.com/NixOS/nixpkgs/pull/386514/commits/90c4dbf7ea208ab6c76bee7d300bc300bb0332bb
