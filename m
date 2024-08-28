From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.haskell-language-server: fix package
Date: Wed, 28 Aug 2024 08:25:32 +0000
Message-ID: <337720.rc1734219924@nixpkgs.nixlore.dev>
In-Reply-To: <337720.rc1733584414@nixpkgs.nixlore.dev>
References: <337720@nixpkgs.nixlore.dev> <337720.rc1733584414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337720#discussion_r1734219924
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -226391,7 +226411,6 @@ self: {
>         ];
>         description = "Haskell binding to OpenCV-3.x extra modules";
>         license = lib.licenses.bsd3;
> -       hydraPlatforms = lib.platforms.none;

Huh, I can look into this later today and fix it on haskell-updates. Then you can rebase and don't need to worry about this.
