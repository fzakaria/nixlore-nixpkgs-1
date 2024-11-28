From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Thu, 28 Nov 2024 08:26:53 +0000
Message-ID: <358115.rc1861719862@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1860247665@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1860247665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1861719862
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

What would you do in the case of qbittorrent-enhanced?
The name of the binary is qbittorrent as well after compiling.
Would you just rename postInstall and mainProgram to use just qbittorrent instead of qbittorrent-enhanced?
