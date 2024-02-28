From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: support gtk4
Date: Wed, 28 Feb 2024 19:44:59 +0000
Message-ID: <291033.rc1506500693@nixpkgs.nixlore.dev>
In-Reply-To: <291033.rc1506267458@nixpkgs.nixlore.dev>
References: <291033@nixpkgs.nixlore.dev> <291033.rc1506267458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291033#discussion_r1506500693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -4,7 +4,7 @@
>  , freetype, fontconfig, libXft, libXrender, libxcb, expat
>  , libuuid
>  , libxml2
> -, glib, gtk3, pango, gdk-pixbuf, cairo, atk, at-spi2-atk, at-spi2-core
> +, glib, gtk3, gtk4, pango, gdk-pixbuf, cairo, atk, at-spi2-atk, at-spi2-core

We don't depend on gtk2 directly and we probably can't depend on qt5 and qt6 at the same time anyway.
