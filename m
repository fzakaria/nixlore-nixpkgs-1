From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: migrate lib.attrsets to use doc-comments
Date: Wed, 20 Mar 2024 00:37:39 +0000
Message-ID: <296186.rc1531335942@nixpkgs.nixlore.dev>
In-Reply-To: <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
References: <296186@nixpkgs.nixlore.dev> <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296186#discussion_r1531335942
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -579,76 +903,145 @@ rec {
> [...]
> +  /**
> +    Apply a function to each element in an attribute set, creating a new attribute set.
>  
> -     Example:
> -       mapAttrs (name: value: name + "-" + value)
> -          { x = "foo"; y = "bar"; }
> -       => { x = "x-foo"; y = "y-bar"; }
> +    # Type

```suggestion
    # Inputs
    
    `f`
    
    : A function that takes an attribute name and its value, and returns the new value for the attribute.
    
    `attrset`
    
    : The attribute set to iterate through.
    
    # Type
```
