From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 15 Jan 2025 11:33:48 +0000
Message-ID: <287852.rc1916402277@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1509635530@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1509635530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1916402277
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

Yes, Factor people are actively working on retiring gtk2, but they are not there, yet.
