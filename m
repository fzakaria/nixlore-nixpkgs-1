From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate filesets to doc-comment format
Date: Sun, 14 Apr 2024 17:55:24 +0000
Message-ID: <303811.rc1564843684@nixpkgs.nixlore.dev>
In-Reply-To: <303811.rc1564335835@nixpkgs.nixlore.dev>
References: <303811@nixpkgs.nixlore.dev> <303811.rc1564335835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303811#discussion_r1564843684
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -286,83 +329,98 @@ in {
> [...]
> -        fileset = ./.;
> -      }
> -      => <error>
> +    # Inputs
> +
> +    Takes an attribute set with the following attributes
> +
> +    ## root (required, Path)

I wanted to try a better way than doing a nested definition list. Because this function only takes one input which is an attribute set with some attributes.

This would be

```md

structured function argument
: root
    : definition of root
    where must the next line start ?
    
    are line breaks okay?
    
: fileset
    : definition of fileset
```


I always mess up the indentation with nested definition lists-
