From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Move away from wiki.gnome.org (part 1)
Date: Tue, 30 Apr 2024 16:43:23 +0000
Message-ID: <308019.rc1585188797@nixpkgs.nixlore.dev>
In-Reply-To: <308019.rc1585101884@nixpkgs.nixlore.dev>
References: <308019@nixpkgs.nixlore.dev> <308019.rc1585101884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308019#discussion_r1585188797
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = with lib; {
> -    homepage = "https://wiki.gnome.org/Projects/Tracker";
> +    homepage = "https://gitlab.gnome.org/GNOME/tracker";

Shall I assume the actual homepage is preferred compared to the source code repo? e.g. For https://wiki.gnome.org/Apps/Calculator (TBD in next PR) we use https://apps.gnome.org/Calculator/ instead of https://gitlab.gnome.org/GNOME/gnome-calculator
