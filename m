From: "nikolaiser" <nikolaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-next: Init at 3.5.1
Date: Fri, 23 Aug 2024 12:15:27 +0000
Message-ID: <336735.rc1728875059@nixpkgs.nixlore.dev>
In-Reply-To: <336735.rc1728855359@nixpkgs.nixlore.dev>
References: <336735@nixpkgs.nixlore.dev> <336735.rc1728855359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336735#discussion_r1728875059
X-GitHub-Login: nikolaiser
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
> +stdenv.mkDerivation (finalAttrs: rec {

Fixed
