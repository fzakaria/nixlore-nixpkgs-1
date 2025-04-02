From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.haskell-language-server: fix deps
Date: Wed, 02 Apr 2025 00:54:51 +0000
Message-ID: <395339.rc2023857243@nixpkgs.nixlore.dev>
In-Reply-To: <395339.patch.de68ab24b5b2@nixpkgs.nixlore.dev>
References: <395339@nixpkgs.nixlore.dev> <395339.patch.de68ab24b5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395339#discussion_r2023857243
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -58862,7 +58862,6 @@ self: {
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;
>         mainProgram = "cabal-add";
> -       broken = true;

`./maintainers/scripts/haskell/regenerate-hackage-packages.sh` is currently broken so I removed by hand
