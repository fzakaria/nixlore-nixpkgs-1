From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Wed, 27 Nov 2024 14:28:24 +0000
Message-ID: <358115.rc1860766262@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1860247665@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1860247665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1860766262
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    wrapGAppsHook3
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs =
> +    [
> +      boost
> +      hicolor-icon-theme

And I think theming is a system level thing, not package level, unless the package explicitly need it.
