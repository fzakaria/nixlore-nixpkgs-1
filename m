From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: 47.3 -> 48.2
Date: Tue, 13 May 2025 12:29:21 +0000
Message-ID: <406739.rc2086704765@nixpkgs.nixlore.dev>
In-Reply-To: <406739.patch.c4199ee420e5@nixpkgs.nixlore.dev>
References: <406739@nixpkgs.nixlore.dev> <406739.patch.c4199ee420e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406739#discussion_r2086704765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -85,12 +85,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        gtk4
> +      gtksourceview5
>        gsettings-desktop-schemas
>        libadwaita
>        libarchive
>        libgxps
>        librsvg
>        libspectre

This is no longer used.
