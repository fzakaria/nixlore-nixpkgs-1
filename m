From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sun, 25 Aug 2024 01:51:33 +0000
Message-ID: <331384.rc1730194138@nixpkgs.nixlore.dev>
In-Reply-To: <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730194138
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1209,6 +1246,41 @@ rec {
>      in
>      recurse [ ] set;
>  
> +  /**
> +    Like [`lib.attrsets.mapAttrsRecursiveCond`](#function-library-lib.attrsets.mapAttrsRecursiveCond) but also recurses on lists. In other words it recurses over an arbitrary nesting of attrsets and lists.
> +
> +    :::{#map-data-recursive-cond-example .example}

```suggestion
    # Examples
    :::{#map-data-recursive-cond-example .example}
```

See https://github.com/NixOS/nixpkgs/tree/master/doc#documentation-conventions (scroll down to "When documenting functions...")

Also please match the conventional Inputs, Type, Examples structure
