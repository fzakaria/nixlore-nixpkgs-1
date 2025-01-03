From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Fri, 03 Jan 2025 23:05:32 +0000
Message-ID: <369146.rc1902227047@nixpkgs.nixlore.dev>
In-Reply-To: <369146.rc1899144937@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev> <369146.rc1899144937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#discussion_r1902227047
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1094,6 +1094,44 @@ rec {
> [...]
> +
> +    : Attribute set to map over.
> +
> +    # Type
> +
> +    ```
> +    # FIXME
> +    concatMapAttrsToList :: (String -> a -> b) -> AttrSet -> [b]

This, right?

```suggestion
    # FIXME
    concatMapAttrsToList :: (String -> a -> [b]) -> AttrSet -> [b]
```
