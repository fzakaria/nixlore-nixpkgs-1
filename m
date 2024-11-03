From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-auth: package improvements
Date: Sun, 03 Nov 2024 11:26:53 +0000
Message-ID: <353166.rc1826960288@nixpkgs.nixlore.dev>
In-Reply-To: <353166.rc1826959046@nixpkgs.nixlore.dev>
References: <353166@nixpkgs.nixlore.dev> <353166.rc1826959046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353166#discussion_r1826960288
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -78,16 +76,7 @@ flutter324.buildFlutterApplication rec {
> [...]
> -    install -D $FAV $ICO/ente-auth.png
> -    for size in 24 32 42 64 128 256 512; do
> -      D=$ICO/hicolor/''${size}x''${size}/apps
> -      mkdir -p $D
> -      magick $FAV -resize ''${size}x''${size} $D/ente-auth.png
> -    done
> -
> +    install -Dm644 $out/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png $out/share/pixmaps/ente-auth.png

Indeed, thanks for spotting!
