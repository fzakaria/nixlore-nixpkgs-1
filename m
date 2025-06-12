From: "hideyosh1" <hideyosh1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.impatience: add gnome 48 support
Date: Thu, 12 Jun 2025 01:12:50 +0000
Message-ID: <415984.rc2141337010@nixpkgs.nixlore.dev>
In-Reply-To: <415984.patch.9add0a14ed2b@nixpkgs.nixlore.dev>
References: <415984@nixpkgs.nixlore.dev> <415984.patch.9add0a14ed2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415984#discussion_r2141337010
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/impatience/default.nix b/pkgs/desktops/gnome/extensions/impatience/default.nix
> @@ -5,15 +5,15 @@
>    glib,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "gnome-shell-extension-impatience";
>    version = "0.5.2";

okay thanks!!!
