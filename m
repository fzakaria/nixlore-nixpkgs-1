From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc910.haskell-language-server: fix package
Date: Wed, 28 Aug 2024 00:50:41 +0000
Message-ID: <337720.rc1733731043@nixpkgs.nixlore.dev>
In-Reply-To: <337720.rc1733584414@nixpkgs.nixlore.dev>
References: <337720@nixpkgs.nixlore.dev> <337720.rc1733584414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337720#discussion_r1733731043
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -226391,7 +226411,6 @@ self: {
>         ];
>         description = "Haskell binding to OpenCV-3.x extra modules";
>         license = lib.licenses.bsd3;
> -       hydraPlatforms = lib.platforms.none;

Sure I recognise that it's not your fault, rather you happened to be the first person touching haskell packages since the other PR. Still I don't think merging a PR that will break the base branch is the way to go here.
