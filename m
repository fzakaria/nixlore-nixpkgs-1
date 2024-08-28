From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Wed, 28 Aug 2024 09:39:53 +0000
Message-ID: <336414.rc1734344111@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1734344111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,77 @@ rec {
> [...]
> +    That is, it takes one of `x`, `prev: x`, or `final: prev: x`,
> +    and returns `final: prev: x`, where `x` is not a function.
> +
> +    This function is extracted from the implementation of
> +    the fixed-point arguments support of `stdenv.mkDerivation`.
> +    It bridges the gap between `<pkg>.overrideAttrs`
> +    before and after the overlay-style support,
> +    as well as `config.packageOverrides` and `config.overlays` in `pkgs`.

```suggestion
    before and after the overlay-style support.
```

I think this goes into too much detail.
Also I don't think `config.overlays` uses it.
