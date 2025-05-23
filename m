From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:47:48 +0000
Message-ID: <410113.rc2104635178@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104635178
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> -    This type is *strict* in its values, which in turn means attributes
> -    cannot depend on other attributes. See `
> -           types.lazyAttrsOf` for a lazy version.
> -    :::
> +    An attribute set of where all the values are of *`t`* type.
> +
> +    This type is *strict* in its values, which in turn means attributes cannot depend on other attributes.
> +    See `lazy` in `attrsWith`.

```suggestion
    See [`lazy` in `attrsWith`](#sec-option-types-composed-attrsWith-lazy).
```
