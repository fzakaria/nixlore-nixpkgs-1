From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-enhanced: init at 4.6.5.10
Date: Thu, 04 Jul 2024 16:01:43 +0000
Message-ID: <324594.rc1665881868@nixpkgs.nixlore.dev>
In-Reply-To: <324594.patch.bf0b7d6d2d0d@nixpkgs.nixlore.dev>
References: <324594@nixpkgs.nixlore.dev> <324594.patch.bf0b7d6d2d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324594#discussion_r1665881868
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libtorrent-rasterbar
> +    qt5.qtbase
> +    qt5.qttools
> +  ];
> +
> +
> +
> +  meta = {

```suggestion
  ];

  meta = {
```
