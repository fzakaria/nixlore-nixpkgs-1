From: "WoLeo-Z" <WoLeo-Z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.materialyoucolor: init at 2.0.9
Date: Tue, 09 Jul 2024 10:40:55 +0000
Message-ID: <318929.rc1670255213@nixpkgs.nixlore.dev>
In-Reply-To: <318929.rc1669362110@nixpkgs.nixlore.dev>
References: <318929@nixpkgs.nixlore.dev> <318929.rc1669362110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318929#discussion_r1670255213
X-GitHub-Login: WoLeo-Z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/materialyoucolor/default.nix b/pkgs/development/python-modules/materialyoucolor/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +let
> +  test-image = fetchurl {
> +    name = "test-image.jpg";
> +    url = "https://unsplash.com/photos/u9tAl8WR3DI/download";
> +    hash = "sha256-shGNdgOOydgGBtl/JCbTJ0AYgl+2xWvCgHBL+bEoTaE=";
> +  };

https://unsplash.com/photos/low-angle-photography-coconut-trees-during-golden-hour-u9tAl8WR3DI
Free to use under the [Unsplash License](https://unsplash.com/license) .

Also hope will be merged asap. Thanks
