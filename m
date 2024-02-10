From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] add pkgConfigModules metadata to some dependencies of gtk
Date: Sat, 10 Feb 2024 07:55:36 +0000
Message-ID: <285125.rc1485003250@nixpkgs.nixlore.dev>
In-Reply-To: <285125.patch.35dd57bfac61@nixpkgs.nixlore.dev>
References: <285125@nixpkgs.nixlore.dev> <285125.patch.35dd57bfac61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285125#discussion_r1485003250
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -277,5 +283,6 @@ stdenv.mkDerivation rec {
>      maintainers = teams.gnome.members ++ (with maintainers; [ raskin ]);
>      platforms = platforms.all;
>      changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${version}/NEWS";
> +    pkgConfigModules = ["gtk4"];

This package has more `.pc` files within the `gtk4.dev` output.

I added them in eldritch-cookie/nixpkgs#1.
