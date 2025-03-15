From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlt:Add GDK and pango
Date: Sat, 15 Mar 2025 13:43:40 +0000
Message-ID: <377764.rc1996865860@nixpkgs.nixlore.dev>
In-Reply-To: <377764.patch.f397d392b1fd@nixpkgs.nixlore.dev>
References: <377764@nixpkgs.nixlore.dev> <377764.patch.f397d392b1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377764#discussion_r1996865860
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -61,6 +63,8 @@ stdenv.mkDerivation rec {
>        pkg-config
>        which
>        makeWrapper
> +      pango
> +      gdk-pixbuf

These should go in buildInputs instead, indeed
