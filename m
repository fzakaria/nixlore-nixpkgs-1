From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.recursiveCollect: init
Date: Sun, 25 Aug 2024 02:02:37 +0000
Message-ID: <331375.rc1730195002@nixpkgs.nixlore.dev>
In-Reply-To: <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev> <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375#discussion_r1730195002
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -872,6 +878,62 @@ rec {
>      else
>        [];
>  
> +
> +  /**
> +    Recursively collect sets that verify a given predicate named `pred` from the arbitrary nesting of

```suggestion
    Recursively collect values that verify a given predicate named `pred` from the arbitrary nesting of
```
