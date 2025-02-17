From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Mon, 17 Feb 2025 14:11:29 +0000
Message-ID: <382627.rc1958305850@nixpkgs.nixlore.dev>
In-Reply-To: <382627.rc1957409271@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.rc1957409271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1958305850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -163,29 +188,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      fuse3
> +      gdk-pixbuf
> +      gpgme
> +      gsettings-desktop-schemas
> +      json-glib
> +      libarchive
> +      libcap
> +      librsvg # for flatpak-validate-icon

Ah, I thought we execute flatpak-validate-icon at build time.
