From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Wed, 11 Sep 2024 14:31:39 +0000
Message-ID: <325479.rc1754760963@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1754760963
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,98 @@ rec {
> [...]
> +    # Examples
> +    :::{.example}
> +    ## `lib.fixedPoints.composeManyExtensions` usage example
> +
> +    ```nix
> +    let
> +      # The "original function" that is extended by the overlays.
> +      # Note that it doesn't have prev: as argument since it can be thought of as the first function.

```suggestion
      # Note that it doesn't have prev: as argument since no overlay function precedes it in the fixpoint computation.
```

```suggestion
      # Note that it doesn't have prev: as argument since no overlay function precedes it.
```
