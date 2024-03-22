From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nxengine-evo: 2.6.4 -> 2.6.5-1
Date: Fri, 22 Mar 2024 13:12:03 +0000
Message-ID: <286570.rc1535551301@nixpkgs.nixlore.dev>
In-Reply-To: <286570.rc1524012472@nixpkgs.nixlore.dev>
References: <286570@nixpkgs.nixlore.dev> <286570.rc1524012472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286570#discussion_r1535551301
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxengine-evo/package.nix b/pkgs/by-name/nx/nxengine-evo/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    homepage = "https://github.com/nxengine/nxengine-evo";
> +    description = "A complete open-source clone/rewrite of the masterpiece jump-and-run platformer Doukutsu Monogatari (also known as Cave Story)";
> +    license = with lib.licenses; [
> +      gpl3Plus               # Game engine
> +    ] ++ lib.optionals includeAssets [
> +      unfreeRedistributable  # Game assets, freeware
> +    ];
> +    maintainers = with lib.maintainers; [ AndersonTorres ];

Yes it has. I will verify this once more
