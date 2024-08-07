From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Wed, 07 Aug 2024 03:18:30 +0000
Message-ID: <330010.rc1706328093@nixpkgs.nixlore.dev>
In-Reply-To: <330010.patch.b1371135b5db@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev> <330010.patch.b1371135b5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#discussion_r1706328093
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -269,6 +269,37 @@ rec {
> [...]
> +  /**
> +    Like [`concatMapStringsSep`](#function-library-lib.strings.concatMapStringsSep)
> +    but takes an attribute set instead of a list.
> +
> +    # Type
> +
> +    ```
> +    concatMapStringAttrsSep :: String -> (String: Any: String) -> AttrSet -> String

```suggestion
    concatMapStringAttrsSep :: String -> (String -> Any -> String) -> AttrSet -> String
```
