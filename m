From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Thu, 10 Apr 2025 18:40:57 +0000
Message-ID: <395724.rc2038064337@nixpkgs.nixlore.dev>
In-Reply-To: <395724.rc2037114821@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev> <395724.rc2037114821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#discussion_r2038064337
X-GitHub-Login: sternenseemann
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

```suggestion
          sha256 = "e2f12a922754fd28511512875bf6d9eb3e0cce7fc963a7266f6e1661aeabd7ed";
```


from

```
e2f12a922754fd28511512875bf6d9eb3e0cce7fc963a7266f6e1661aeabd7ed  ./ghc-9.8.4-aarch64-apple-darwin.tar.xz
```
