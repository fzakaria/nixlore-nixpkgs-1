From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Sat, 22 Jun 2024 19:22:03 +0000
Message-ID: <321785.rc1649775712@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649749890@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649749890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1649775712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/libgnome-keyring/default.nix b/pkgs/desktops/gnome/core/libgnome-keyring/default.nix
> @@ -13,9 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" "dev" ];
>  
> +  strictDeps = true;
>    propagatedBuildInputs = [ glib gobject-introspection dbus libgcrypt ];
>    nativeBuildInputs = [ pkg-config intltool ];

I do not want to touch this. It should die already.
