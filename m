From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk4:_4.12.4_=E2=86=92_4.12.5?=
Date: Sun, 04 Feb 2024 15:41:14 +0000
Message-ID: <286303.rc1477346032@nixpkgs.nixlore.dev>
In-Reply-To: <286303.patch.ac193f068461@nixpkgs.nixlore.dev>
References: <286303@nixpkgs.nixlore.dev> <286303.patch.ac193f068461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286303#discussion_r1477346032
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
> -    sha256 = "umfGSY5Vmfko7a+54IoyCt+qUKsvDab8arIlL8LVdSA=";
> +    sha256 = "sha256-KLNW1ZDuaO9ibi75ggst0hRBSEqaBCpaPwxA6d/E9Pg=";
>    };
>  
>    patches = [

The darwin patch does not apply. (Cherry-picked this onto nixos-unstable so it is actually feasible to build this.)
