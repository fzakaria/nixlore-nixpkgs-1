From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: support gtk4
Date: Wed, 28 Feb 2024 20:06:52 +0000
Message-ID: <291033.rc1506581643@nixpkgs.nixlore.dev>
In-Reply-To: <291033.rc1506267458@nixpkgs.nixlore.dev>
References: <291033@nixpkgs.nixlore.dev> <291033.rc1506267458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291033#discussion_r1506581643
X-GitHub-Login: matklad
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

Yeah, this does seem to work for me locally:

https://github.com/NixOS/nixpkgs/pull/292148

Don't understand enough about nixpkgs to judge whether this is a good idea or not :)
