From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 15:49:33 +0000
Message-ID: <342365.rc1807876578@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1807770604@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1807770604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807876578
X-GitHub-Login: Redhawk18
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

[Not wrote by me, wrote by the maintainers here. ](https://github.com/edo9300/edopro?tab=readme-ov-file#project-ignis-edopro-)
