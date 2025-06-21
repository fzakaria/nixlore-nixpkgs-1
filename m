From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-glib-translator: adress code review
Date: Sat, 21 Jun 2025 13:02:48 +0000
Message-ID: <418736.rc2160032907@nixpkgs.nixlore.dev>
In-Reply-To: <418736.patch.cdc7171be1b6@nixpkgs.nixlore.dev>
References: <418736@nixpkgs.nixlore.dev> <418736.patch.cdc7171be1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418736#discussion_r2160032907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
> @@ -30,19 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  buildInputs = [
> -    glib
> -    gobject-introspection
> -    gtk3
> -  ];
> +  buildInputs = [ gdk-pixbuf ];

I would just drop gdk-pixbuf since it is not really  used.
