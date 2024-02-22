From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gegl:_0.4.46_=E2=86=92_0.4.48?=
Date: Thu, 22 Feb 2024 22:01:46 +0000
Message-ID: <290698.rc1499987150@nixpkgs.nixlore.dev>
In-Reply-To: <290698.rc1499974758@nixpkgs.nixlore.dev>
References: <290698@nixpkgs.nixlore.dev> <290698.rc1499974758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290698#discussion_r1499987150
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -65,6 +56,7 @@ stdenv.mkDerivation rec {
>      vala
>      gobject-introspection
>      gtk-doc
> +    gi-docgen

From my understanding, both are required to build the package. The gi-docgen'd files do show up in the result (under doc/gegl-0.4)
