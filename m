From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Fri, 29 Nov 2024 02:09:05 +0000
Message-ID: <358112.rc1862840949@nixpkgs.nixlore.dev>
In-Reply-To: <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev> <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#discussion_r1862840949
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
> @@ -1,48 +1,95 @@
> [...]
> -    libtorrent-rasterbar
> -    qt5.qtbase
> -    qt5.qttools
> -  ];
> +  buildInputs =
> +    [
> +      boost
> +      hicolor-icon-theme

```suggestion
```
Same as https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1860247665
