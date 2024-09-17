From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 22:39:21 +0000
Message-ID: <342365.rc1764102383@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764102383
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +    ${imagemagick}/bin/magick \
> +        ${assets.src}/textures/AppIcon.png \
> +        -resize 256x256 \
> +        $out/share/icons/hicolor/256x256/apps/EDOPro.png
> +  '';
> +
> +  meta = with lib; {
> +    description = "The bleeding-edge automatic duel simulator, a fork of the YGOPro client.";

We should set `mainProgram` as well
