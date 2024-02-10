From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] add pkgConfigModules metadata to some dependencies of gtk
Date: Sat, 10 Feb 2024 07:54:10 +0000
Message-ID: <285125.rc1485002475@nixpkgs.nixlore.dev>
In-Reply-To: <285125.patch.c8052997aee2@nixpkgs.nixlore.dev>
References: <285125@nixpkgs.nixlore.dev> <285125.patch.c8052997aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285125#discussion_r1485002475
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -32,10 +33,18 @@ stdenv.mkDerivation rec {
> [...]
> +    };
> +  };
>    meta = with lib; {
>      homepage = "https://github.com/fribidi/fribidi";
>      description = "GNU implementation of the Unicode Bidirectional Algorithm (bidi)";
>      license = licenses.lgpl21;
>      platforms = platforms.unix;
> +    pkgConfigModules = ["fribidi"];

Try to follow the existing style with whitespace. Usually nix list are padded with spaces.
