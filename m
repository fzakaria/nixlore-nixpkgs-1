From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:17:19 +0000
Message-ID: <316862.rc1624247135@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624247135
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -243,6 +361,35 @@ rec {
>      apply = x: throw "Option value is not readable because the option is not declared.";
>    } // attrs);
>  
> +  /**
> +    Merges multiple definitions of an option into a single value
> +    by checking that they are all equal.

```suggestion
    A merge function that merges multiple definitions of an option into a single value
    by checking that they are all equal.
    Merge functions are typically used for constructing option types.
```
