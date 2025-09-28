From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spago-legacy: 0.21.0 -> 0.21.1, rename from spago
Date: Sun, 28 Sep 2025 15:15:41 +0000
Message-ID: <324944.rc2386086488@nixpkgs.nixlore.dev>
In-Reply-To: <324944.rc2385519278@nixpkgs.nixlore.dev>
References: <324944@nixpkgs.nixlore.dev> <324944.rc2385519278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324944#discussion_r2386086488
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/purescript/spago-legacy/update.sh b/pkgs/development/tools/purescript/spago-legacy/update.sh
> @@ -1,10 +1,10 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl jq haskellPackages.cabal2nix-unstable.bin nix-prefetch-scripts -I nixpkgs=.
> +#!nix-shell -i bash -p curl jq haskellPackages.cabal2nix-unstable.bin nix-prefetch-scripts nixfmt -I nixpkgs=.

Done.
