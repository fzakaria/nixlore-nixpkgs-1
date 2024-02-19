From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgie.budgie-control-center: 1.3.0 -> 1.4.0
Date: Mon, 19 Feb 2024 13:03:48 +0000
Message-ID: <289788.rc1494520588@nixpkgs.nixlore.dev>
In-Reply-To: <289788.patch.a4b8c1c95281@nixpkgs.nixlore.dev>
References: <289788@nixpkgs.nixlore.dev> <289788.patch.a4b8c1c95281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289788#discussion_r1494520588
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/default.nix b/pkgs/desktops/budgie/budgie-control-center/default.nix
> @@ -158,7 +162,7 @@ stdenv.mkDerivation rec {
>        --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
>        --prefix XDG_DATA_DIRS : "${librsvg}/share"
>        # WM keyboard shortcuts
> -      --prefix XDG_DATA_DIRS : "${gnome.mutter}/share"
> +      --prefix XDG_DATA_DIRS : "${magpie}/share"

I think using mutter for this is fine, anyway our magpie does not provide keyboard shortcuts right now https://github.com/NixOS/nixpkgs/commit/31c1161b085f151234812086269881b0adeb7257 :-)
