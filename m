From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:02:51 +0000
Message-ID: <316862.rc1624230558@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624230558
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
> +    ```
> +
> +    :::
> +
> +    # Type
> +
> +    ```
> +    isOption :: a -> bool

`bool` is also a module system type; and Nix types don't have a standardized syntax yet.
I'd suggest to differentiate them, because a _`types.bool` definition_ is not necessarily a valid boolean.

```suggestion
    isOption :: a -> Bool
```

This is also more consistent with the Haskell-inspired type syntax you're using.
