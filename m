From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Sun, 15 Sep 2024 12:54:43 +0000
Message-ID: <301440.rc1760041875@nixpkgs.nixlore.dev>
In-Reply-To: <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev> <301440.patch.01dac7c62c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#discussion_r1760041875
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -9,16 +9,22 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    installPhase = ''
>      runHook preInstall
>  
>      install -Dm644 *.ttf -t $out/share/fonts/truetype
>      install -Dm644 *.otf -t $out/share/fonts/opentype
>      install -Dm644 *.bdf -t $out/share/fonts/misc
>      install -Dm644 *.otb -t $out/share/fonts/misc
> +    install -Dm644 *.fnt -t $out/share/fonts/misc

https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=psf-cozette looks like using bdf2psf for this purpose. Will fnt2psf be better replacement?
