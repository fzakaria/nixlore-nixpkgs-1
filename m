From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: add XDG desktop file and format with nixfmt-rfc-style
Date: Wed, 17 Jul 2024 01:15:08 +0000
Message-ID: <326697.rc1680235323@nixpkgs.nixlore.dev>
In-Reply-To: <326697.rc1676857168@nixpkgs.nixlore.dev>
References: <326697@nixpkgs.nixlore.dev> <326697.rc1676857168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326697#discussion_r1680235323
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -26,14 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [ ./assets-path.diff ];
>  
>    postPatch = ''
> -     substituteInPlace src/poptracker.cpp --replace "@assets@" "$out/share/$pname/"
> +    substituteInPlace src/poptracker.cpp --replace "@assets@" "$out/share/$pname/"

Fixed
