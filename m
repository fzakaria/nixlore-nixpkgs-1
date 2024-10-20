From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 15:53:26 +0000
Message-ID: <342365.rc1807877258@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1807770604@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1807770604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807877258
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +        -resize 256x256 \
> +        $out/share/icons/hicolor/256x256/apps/EDOPro.png
> +  '';
> +
> +  passthru.updateScript = ./update.py;
> +
> +  meta = with lib; {
> +    description = "The bleeding-edge automatic duel simulator, a fork of the YGOPro client.";

Irrelevant where the text is from, please change it to conform to [our requirements](https://github.com/NixOS/nixpkgs/tree/4dc56d122ad55c4209f3c0108d12f12a9f9a56c0/pkgs#meta-attributes).
