From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Fri, 04 Jul 2025 13:02:23 +0000
Message-ID: <355616.rc2185320027@nixpkgs.nixlore.dev>
In-Reply-To: <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev> <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#discussion_r2185320027
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1864,6 +1868,44 @@ rec {
> [...]
> +    Removes duplicate strings from the `list`. O(n log n) complexity.
> +
> +    :::{.note}
> +    Order is not preserved
> +
> +    All elements of the list must be strings without context.
> +
> +    If the list contains a non-string element or strings with context this function will fail.

```suggestion
    This function fails when the list contains a non-string element or a [string with context](https://nix.dev/manual/nix/latest/language/string-context.html).
```
