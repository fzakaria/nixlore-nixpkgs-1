From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sat, 06 Sep 2025 12:51:34 +0000
Message-ID: <422342.rc2327294526@nixpkgs.nixlore.dev>
In-Reply-To: <422342.patch.60dfb9bae840@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.patch.60dfb9bae840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2327294526
X-GitHub-Login: sternenseemann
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

May as well do the same for `ghcjs810`, right?
