From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: migrate lib.attrsets to use doc-comments
Date: Wed, 20 Mar 2024 00:51:35 +0000
Message-ID: <296186.rc1531390705@nixpkgs.nixlore.dev>
In-Reply-To: <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
References: <296186@nixpkgs.nixlore.dev> <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296186#discussion_r1531390705
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1034,161 +1621,310 @@ rec {
> [...]
>    getMan = getOutput "man";
> 
> -  /* Pick the outputs of packages to place in `buildInputs`
> +  /**
> +    Pick the outputs of packages to place in `buildInputs`
> 
> -   Type: chooseDevOutputs :: [Derivation] -> [String]
> +    # Type

```suggestion
    # Inputs
    
    `pkgs`
    
    : List of packages.
    
    # Type
```
