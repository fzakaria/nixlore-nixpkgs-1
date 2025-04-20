From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Sun, 20 Apr 2025 02:36:48 +0000
Message-ID: <400202.rc2051619762@nixpkgs.nixlore.dev>
In-Reply-To: <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2051619762
X-GitHub-Login: Aleksanaa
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

Unsure if this needed on darwin. @OPNA2608 Did you test functionality on darwin?
