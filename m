From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 15:37:57 +0000
Message-ID: <299780.rc1543187448@nixpkgs.nixlore.dev>
In-Reply-To: <299780.rc1543179727@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.rc1543179727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543187448
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix b/pkgs/development/compilers/elm/packages/ghc9_2/elm-format/elm-format-test-lib.nix
> @@ -1,6 +1,20 @@
> [...]
> +, mtl
> +, split
> +, tasty
> +, tasty-discover
> +, tasty-hspec
> +, tasty-hunit
> +, text
>  }:

I should be able to rollback, it was mistakenly formatted indeed.
