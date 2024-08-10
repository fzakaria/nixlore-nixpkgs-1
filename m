From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Sat, 10 Aug 2024 21:42:35 +0000
Message-ID: <325479.rc1712748119@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1712748119
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,141 @@ rec {
> [...]
> +      :::{.note}
> +      The order of the overlays in the list is important.
> +      :::
>  
> -    `g`
> -
> -    : 2\. Function argument
> +    : Each overlay function takes two arguments, `final` and `prev`, and returns an attribute set.

```suggestion
    : Each overlay function takes two arguments, by convention `final` and `prev`, and returns an attribute set.
```
