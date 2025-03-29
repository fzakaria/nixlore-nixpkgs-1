From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Sat, 29 Mar 2025 11:08:25 +0000
Message-ID: <390207.rc2019775840@nixpkgs.nixlore.dev>
In-Reply-To: <390207.patch.7a2f616d2f11@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev> <390207.patch.7a2f616d2f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#discussion_r2019775840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -601,10 +601,10 @@ let
> [...]
>        ghc-lib-parser-ex = released;
>        ghc-source-gen = lib.subtractLists [
> -        compilerNames.ghc9121
> +        compilerNames.ghc9122
>        ] released;
>        ghc-tags = lib.subtractLists [
> -        compilerNames.ghc9121
> +        compilerNames.ghc9122

There is one more reference to `ghc9121` for `weeder` further down which should be adjusted as well, I think.
