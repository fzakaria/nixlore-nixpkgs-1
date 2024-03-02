From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Sat, 02 Mar 2024 16:06:26 +0000
Message-ID: <287852.rc1509998319@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1509635530@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1509635530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509998319
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,146 @@
> [...]
> +    [ libogg libvorbis openal openssl pcre udis86 zlib ] ++
> +    (optionals guiSupport [
> +      cairo
> +      freealut
> +      gdk-pixbuf
> +      glib
> +      gnome2.gtkglext
> +      gtk2-x11

Yes, it only supports gtk2 and the old gtkglext.
