From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gegl:_0.4.46_=E2=86=92_0.4.48?=
Date: Sun, 25 Feb 2024 21:28:29 +0000
Message-ID: <290698.rc1501901183@nixpkgs.nixlore.dev>
In-Reply-To: <290698.patch.043c25472154@nixpkgs.nixlore.dev>
References: <290698@nixpkgs.nixlore.dev> <290698.patch.043c25472154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290698#discussion_r1501901183
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -102,7 +88,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dgtk-doc=true"
> +    "-Dgtk-doc=false"

This is the default so it can be removed.
