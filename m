From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cubiomes-viewer: add darwin support
Date: Sat, 23 Aug 2025 20:11:58 +0000
Message-ID: <424754.rc2296305176@nixpkgs.nixlore.dev>
In-Reply-To: <424754.rc2295788071@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev> <424754.rc2295788071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754#discussion_r2296305176
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubiomes-viewer/package.nix b/pkgs/by-name/cu/cubiomes-viewer/package.nix
> @@ -45,26 +41,36 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/share/{pixmaps,applications}
> -    cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
> -    cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
> +          mkdir -p $out/share/{pixmaps,applications}
> +          cp rc/icons/map.png $out/share/pixmaps/com.github.cubitect.cubiomes-viewer.png
> +          cp etc/com.github.cubitect.cubiomes-viewer.desktop $out/share/applications
> +        ''
> +    }

Fair enough, as i said this was a nit :)
