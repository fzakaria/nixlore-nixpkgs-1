From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfwbar 1.0_beta13 -> 1.0_beta14
Date: Wed, 12 Jun 2024 13:41:16 +0000
Message-ID: <319293.rc1636487993@nixpkgs.nixlore.dev>
In-Reply-To: <319293.patch.3532ff0eaee8@nixpkgs.nixlore.dev>
References: <319293@nixpkgs.nixlore.dev> <319293.patch.3532ff0eaee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319293#discussion_r1636487993
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfwbar/package.nix b/pkgs/by-name/sf/sfwbar/package.nix
> @@ -1,18 +1,18 @@
> [...]
> +  gtk-layer-shell,
> +  libpulseaudio,
> +  libmpdclient,
> +  libxkbcommon,
> +  alsa-lib,
> +  makeWrapper,
>  }:
>  stdenv.mkDerivation rec {

nit, but please get rid of the rec

a `let in` block is a better solution, but I think the need for rec will go away once my other comment is resolved
