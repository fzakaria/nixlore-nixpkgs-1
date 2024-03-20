From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: migrate lib.attrsets to use doc-comments
Date: Wed, 20 Mar 2024 00:30:07 +0000
Message-ID: <296186.rc1531315940@nixpkgs.nixlore.dev>
In-Reply-To: <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
References: <296186@nixpkgs.nixlore.dev> <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296186#discussion_r1531315940
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -342,96 +479,198 @@ rec {
> [...]
>  
> -  /* Collect each attribute named `attr` from a list of attribute
> -     sets.  Sets that don't contain the named attribute are ignored.
> +  /**
> +    Collect each attribute named `attr` from a list of attribute
> +    sets.  Sets that don't contain the named attribute are ignored.
> +
> +    # Type

```suggestion
    # Inputs
    
    `attr`
    
    : The attribute name to get out of the sets.
    
    `list`
    
    : The list of attribute sets to go through
    
    # Type
```
