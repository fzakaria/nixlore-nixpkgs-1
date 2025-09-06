From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sat, 06 Sep 2025 12:58:01 +0000
Message-ID: <422342.rc2327315393@nixpkgs.nixlore.dev>
In-Reply-To: <422342.rc2327294526@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.rc2327294526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2327315393
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -495,6 +486,9 @@ in
>            )
>          );
>      }
> +    // pkgs.lib.optionalAttrs config.allowAliases {
> +      ghcjs = throw "'haskell.compiler.ghcjs' has been removed. Please use 'pkgsCross.ghcjs' instead."; # Added 2025-09-06

Done.
