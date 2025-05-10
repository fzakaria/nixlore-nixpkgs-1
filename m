From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9102: init at 9.10.2
Date: Sat, 10 May 2025 22:15:10 +0000
Message-ID: <403999.rc2083299472@nixpkgs.nixlore.dev>
In-Reply-To: <403999.rc2074143921@nixpkgs.nixlore.dev>
References: <403999@nixpkgs.nixlore.dev> <403999.rc2074143921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403999#discussion_r2083299472
X-GitHub-Login: sternenseemann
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

80af5772df7e, just doesn't work it seems.
