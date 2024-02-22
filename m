From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gegl:_0.4.46_=E2=86=92_0.4.48?=
Date: Thu, 22 Feb 2024 21:47:56 +0000
Message-ID: <290698.rc1499974758@nixpkgs.nixlore.dev>
In-Reply-To: <290698.patch.043c25472154@nixpkgs.nixlore.dev>
References: <290698@nixpkgs.nixlore.dev> <290698.patch.043c25472154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290698#discussion_r1499974758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -65,6 +56,7 @@ stdenv.mkDerivation rec {
>      vala
>      gobject-introspection
>      gtk-doc
> +    gi-docgen

Does this not replace gtk-doc? Do the new docs properly go to devdoc output?
