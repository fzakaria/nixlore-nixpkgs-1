From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add details on `mapAttrsRecursive[Cond]`
Date: Wed, 06 Mar 2024 08:44:11 +0000
Message-ID: <293509.rc1514051027@nixpkgs.nixlore.dev>
In-Reply-To: <293509.patch.3c22bb9942ca@nixpkgs.nixlore.dev>
References: <293509@nixpkgs.nixlore.dev> <293509.patch.3c22bb9942ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293509#discussion_r1514051027
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -680,52 +680,67 @@ rec {
> [...]
> +    ```
>    */
>    mapAttrsRecursiveCond =
> -    # A function, given the attribute set the recursion is currently at, determine if to recurse deeper into that attribute set.
> +    # A function that, given the attribute set the recursion is currently at, determines if to recurse deeper into that attribute set.
>      cond:
> -    # A function, given a list of attribute names and a value, returns a new value.
> +    # A function, given an attribute path as a list of strings and the corresponding attribute value, returns a new value.

```suggestion
    # A function that, given an attribute path as a list of strings and the corresponding attribute value, returns a new value.
```
