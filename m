From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Wed, 27 Nov 2024 13:30:58 +0000
Message-ID: <358115.rc1860668901@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1860247665@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1860247665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1860668901
X-GitHub-Login: KSJ2000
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

Is a fallback theme too much?
https://gitlab.archlinux.org/archlinux/packaging/packages/qbittorrent/-/blob/main/PKGBUILD#L49
