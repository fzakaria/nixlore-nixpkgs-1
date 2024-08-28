From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Wed, 28 Aug 2024 09:45:22 +0000
Message-ID: <336414.rc1734351618@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1734351618
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -394,4 +394,77 @@ rec {
> [...]
> +      if lib.isFunction fPrev then
> +        # f is (final: prev: { ... })
> +        f final prev
> +      else
> +        # f is (prev: { ... })
> +        fPrev
> +    else
> +      # f is { ... }

```suggestion
      # f is not a function; probably { ... }
```
