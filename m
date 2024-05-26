From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelshark: 2.2.1 -> 2.3.1
Date: Sun, 26 May 2024 11:34:46 +0000
Message-ID: <290920.rc1615167416@nixpkgs.nixlore.dev>
In-Reply-To: <290920.rc1615148329@nixpkgs.nixlore.dev>
References: <290920@nixpkgs.nixlore.dev> <290920.rc1615148329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290920#discussion_r1615167416
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
> @@ -1,22 +1,22 @@
> [...]
> +{ lib, stdenv, fetchzip, qtbase, qtscxml, cmake, asciidoc
>  , docbook_xsl, json_c, mesa_glu, freeglut, trace-cmd, pkg-config
> -, libtraceevent, libtracefs, freefont_ttf
> +, libtraceevent, libtracefs, freefont_ttf, wrapQtAppsHook
>  }:
>  
> -mkDerivation rec {
> +stdenv.mkDerivation rec {

Neat!
