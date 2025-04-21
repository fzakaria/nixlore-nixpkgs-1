From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Mon, 21 Apr 2025 23:47:17 +0000
Message-ID: <400202.rc2053120851@nixpkgs.nixlore.dev>
In-Reply-To: <400202.rc2051619762@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.rc2051619762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2053120851
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
> @@ -60,6 +62,8 @@ gccStdenv.mkDerivation (finalAttrs: {
>      [
>        libpng
>        zlib
> +      libGLU
> +      xorg.libX11

hmm seems like gha doesn't want to build it b/c it's already in the cache which would suggest that it works fine on darwin
