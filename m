From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:47:36 +0000
Message-ID: <410113.rc2104634839@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104634839
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> -    that value will be returned instead of throwing an error. So if the
> -    type of `foo.attr` was `lazyAttrsOf (nullOr int)`, `null` would be
> -    returned instead for the same `mkIf false` definition.
> -    :::
> +    An attribute set of where all the values are of *`t`* type.
> +
> +    This is the lazy version of `types.attrsOf`, allowing attributes to depend on each other, at the cost of potentially containing more attributes than desirable.
> +    See `lazy` in `attrsWith`.

```suggestion
    See [`lazy` in `attrsWith`](#sec-option-types-composed-attrsWith-lazy).
```
