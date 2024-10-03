From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-next: Init at 3.5.1
Date: Thu, 03 Oct 2024 21:27:02 +0000
Message-ID: <336735.rc1786862477@nixpkgs.nixlore.dev>
In-Reply-To: <336735.patch.a03eab619f78@nixpkgs.nixlore.dev>
References: <336735@nixpkgs.nixlore.dev> <336735.patch.a03eab619f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336735#discussion_r1786862477
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
> @@ -1,15 +1,25 @@
> [...]
> +  fetchurl,
> +  makeWrapper,
> +  jre,
> +  ncurses,
> +}:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

TIL - I didn't know you could do this in `mkDerivation`
