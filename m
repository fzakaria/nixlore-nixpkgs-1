From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: add `arch64-darwin` support
Date: Tue, 05 Nov 2024 10:54:19 +0000
Message-ID: <352519.rc1829145434@nixpkgs.nixlore.dev>
In-Reply-To: <352519.rc1828286499@nixpkgs.nixlore.dev>
References: <352519@nixpkgs.nixlore.dev> <352519.rc1828286499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352519#discussion_r1829145434
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -76,6 +77,13 @@ stdenv.mkDerivation rec {
>      install -Dm644 build/jameica-icon.png $out/share/pixmaps/jameica.png
>      cp ${desktopItem}/share/applications/* $out/share/applications/
>  
> +    # Create .app bundle for macOS

thanks!
