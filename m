From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Sat, 10 Aug 2024 21:53:59 +0000
Message-ID: <325479.rc1712754788@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1712754788
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,141 @@ rec {
> [...]
> +      composeManyExtensions :: [ OverlayFn ] -> OverlayFn
>      ```
> +
> +    # Examples
> +    :::{.example}
> +    ## `lib.fixedPoints.composeManyExtensions` usage example without `lib.extends`
> +
> +    The following usage of `lib.fixedPoints.composeManyExtensions` without `lib.extends` demonstrates overlays as an atomic concept.

Why atomic?

I'm inclined to keep it simple

```suggestion
    The following usage of `lib.fixedPoints.composeManyExtensions` without `lib.extends` demonstrates overlays as an concept.
```
