From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: migrate lib.attrsets to use doc-comments
Date: Wed, 20 Mar 2024 00:50:47 +0000
Message-ID: <296186.rc1531387739@nixpkgs.nixlore.dev>
In-Reply-To: <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
References: <296186@nixpkgs.nixlore.dev> <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296186#discussion_r1531387739
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1034,161 +1621,310 @@ rec {
> [...]
> +  /**
> +    Get a package's `man` output.
> +    If the output does not exist, fallback to `.out` and then to the default.
> 
> -     Example:
> -       getMan pkgs.openssl
> -       => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-man"
> +    # Type

```suggestion
    # Inputs
    
    `pkg`
    
    : The package whose `man` output will be retrieved.
    
    # Type
```
