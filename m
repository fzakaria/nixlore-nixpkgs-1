From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 22:54:50 +0000
Message-ID: <336172.rc1724073273@nixpkgs.nixlore.dev>
In-Reply-To: <336172.r2249236374@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev> <336172.r2249236374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172#discussion_r1724073273
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vv/vvvvvv/package.nix b/pkgs/by-name/vv/vvvvvv/package.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
>        name = "VVVVVV";
>        desktopName = "VVVVVV";
>        comment = meta.description;
> -      exec = pname;
> +      exec = "vvvvvv";
>        icon = "VVVVVV";

golly
