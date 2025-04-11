From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Fri, 11 Apr 2025 09:01:46 +0000
Message-ID: <395724.rc2039125036@nixpkgs.nixlore.dev>
In-Reply-To: <395724.rc2037114821@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev> <395724.rc2037114821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#discussion_r2039125036
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
> @@ -0,0 +1,495 @@
> [...]
> +          }
> +        ];
> +      };
> +      aarch64-darwin = {
> +        variantSuffix = "";
> +        src = {
> +          url = "${downloadsUrl}/${version}/ghc-${version}-aarch64-apple-darwin.tar.xz";
> +          sha256 = "de7baacfb1513ab0e4ccf8911045cceee84bc8a4e39b89bd975ed3135e5f7d96";

Oops! I've tested all the hashes now.
