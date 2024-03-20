From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: migrate lib.attrsets to use doc-comments
Date: Wed, 20 Mar 2024 00:41:53 +0000
Message-ID: <296186.rc1531348656@nixpkgs.nixlore.dev>
In-Reply-To: <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
References: <296186@nixpkgs.nixlore.dev> <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296186#discussion_r1531348656
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -668,13 +1061,22 @@ rec {
>      This is because the `listToAttrs` removes duplicate names and doesn't preserve the order of the list.
>      :::
>  
> -    Example:
> -      attrsToList { foo = 1; bar = "asdf"; }
> -      => [ { name = "bar"; value = "asdf"; } { name = "foo"; value = 1; } ]
> +    # Type

```suggestion
    # Inputs
    
    `set`
    
    : The attribute set to deconstruct.
    
    # Type
```
