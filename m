From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Fri, 02 May 2025 11:10:53 +0000
Message-ID: <403064.rc2071460412@nixpkgs.nixlore.dev>
In-Reply-To: <403064.rc2069099092@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev> <403064.rc2069099092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2071460412
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -3,7 +3,19 @@
>    lib,
>    fetchurl,
>    pulseaudioSupport ? true,
> -  xdgDesktopPortalSupport ? true,
> +  xdgDesktopPortalPkgs ? (

That works fine too 👍🏽
