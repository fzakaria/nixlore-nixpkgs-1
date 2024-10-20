From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Sun, 20 Oct 2024 11:05:49 +0000
Message-ID: <342365.rc1807775851@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1807775851
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,267 @@
> [...]
> +        ${assets.src}/textures/AppIcon.png \
> +        -resize 256x256 \
> +        $out/share/icons/hicolor/256x256/apps/EDOPro.png
> +  '';
> +
> +  passthru.updateScript = ./update.py;
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/208242

```suggestion
  meta = {
```
