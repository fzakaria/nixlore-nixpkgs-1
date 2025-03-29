From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Sat, 29 Mar 2025 11:54:20 +0000
Message-ID: <390207.rc2019782531@nixpkgs.nixlore.dev>
In-Reply-To: <390207.patch.7a2f616d2f11@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev> <390207.patch.7a2f616d2f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#discussion_r2019782531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -77,7 +77,8 @@ let
>      ghc983
>      ghc984
>      ghc9101
> -    ghc9121
> +    /* exclude ghc9121 due to severe miscompilation bug */
> +    ghc9122

TIL, that nix also has `/* ... */` comments.

But `nixfmt` doesn't like it, so:

```suggestion
    # exclude ghc9121 due to severe miscompilation bug
    ghc9122
```
