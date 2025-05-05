From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9102: init at 9.10.2
Date: Mon, 05 May 2025 20:30:20 +0000
Message-ID: <403999.rc2074143921@nixpkgs.nixlore.dev>
In-Reply-To: <403999.patch.719d5bde46cf@nixpkgs.nixlore.dev>
References: <403999@nixpkgs.nixlore.dev> <403999.patch.719d5bde46cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403999#discussion_r2074143921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -408,7 +433,7 @@ in
>        ghc9122 = callPackage ../development/compilers/ghc/9.12.2.nix {
>          bootPkgs =
>            # No suitable bindist packaged yet
> -          bb.packages.ghc9101;
> +          bb.packages.ghc9102;

It really is a bit confusing that 9.12 is bootstrapped from 9.10, but HEAD is bootstrapped from 9.8.
