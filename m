From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Sun, 16 Feb 2025 20:39:02 +0000
Message-ID: <382627.rc1957409271@nixpkgs.nixlore.dev>
In-Reply-To: <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.patch.750c376688ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957409271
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

Wouldn't that need to go to nativeBuildInputs then?
