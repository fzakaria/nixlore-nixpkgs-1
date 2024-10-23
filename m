From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: cleanup; use `finalAttrs` pattern
Date: Wed, 23 Oct 2024 20:34:27 +0000
Message-ID: <274873.rc1813502562@nixpkgs.nixlore.dev>
In-Reply-To: <274873.r2390481659@nixpkgs.nixlore.dev>
References: <274873@nixpkgs.nixlore.dev> <274873.r2390481659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274873#discussion_r1813502562
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enigma/default.nix b/pkgs/games/enigma/default.nix
> @@ -1,18 +1,36 @@
> [...]
> +libpng,
> +SDL2,
> +SDL2_image,
> +SDL2_mixer,
> +SDL2_ttf,
> +xercesc,
> +xdg-utils,
> +hicolor-icon-theme

```suggestion
```
not used
