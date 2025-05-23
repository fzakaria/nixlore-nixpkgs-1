From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:36:20 +0000
Message-ID: <410113.rc2104614224@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104614224
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +    This is the lazy version of `types.attrsOf`, allowing attributes to depend on each other, at the cost of potentially containing more attributes than desirable.
> +    See `lazy` in `attrsWith`.
>  
>  `types.attrsWith` { *`elemType`*, *`lazy`* ? false, *`placeholder`* ? "name" }
>  
>  :   An attribute set of where all the values are of *`elemType`* type.
>  
> +    Multiple definitions result in the joined attribute set.

```suggestion
    Multiple definitions will be merged in the resulting attribute set.
```

The wording confused me
