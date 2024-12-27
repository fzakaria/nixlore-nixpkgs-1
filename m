From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Fri, 27 Dec 2024 17:49:29 +0000
Message-ID: <355180.rc1898644352@nixpkgs.nixlore.dev>
In-Reply-To: <355180.rc1898634254@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.rc1898634254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1898644352
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub
>  , meson, ninja, pkg-config, scdoc
>  , wayland, wayland-protocols, cairo, gdk-pixbuf
> -, wayland-scanner
> +, wayland-scanner, librsvg, gnome, wrapGAppsHook

For gdk-pixbuf, `wrapGAppsNoGuiHook` should be enough.
