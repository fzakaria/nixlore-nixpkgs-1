From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cozette: add .psf
Date: Sun, 15 Sep 2024 13:45:44 +0000
Message-ID: <301440.rc1760051404@nixpkgs.nixlore.dev>
In-Reply-To: <301440.rc1760041875@nixpkgs.nixlore.dev>
References: <301440@nixpkgs.nixlore.dev> <301440.rc1760041875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301440#discussion_r1760051404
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

As far as I know, `.fnt` is provided for Windows. So I don't have confidence having that in nixpkgs will be good.
