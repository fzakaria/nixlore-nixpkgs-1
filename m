From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Wed, 28 Aug 2024 09:30:01 +0000
Message-ID: <336414.rc1734329997@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1734329997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,77 @@ rec {
> [...]
>      });
> +
> +  /**
> +    Convert to an extending function (overlay).
> +
> +    `toExtension` is the `toFunction` for extending functions (a.k.a. extensions or overlays).
> +    It converts a non-function or a single-argument function to an extending function,
> +    while returning a double-argument function as-is.

```suggestion
    while returning a two-argument function as-is.
```

Maybe it's just me, but double sounds a bit like an intrinsic property, which it isn't here.
