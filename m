From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Thu, 03 Jul 2025 11:32:23 +0000
Message-ID: <355616.rc2182553186@nixpkgs.nixlore.dev>
In-Reply-To: <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev> <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#discussion_r2182553186
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1792,6 +1795,41 @@ rec {
>    */
>    unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
>  
> +
> +  /**
> +    Removes duplicate strings from the `list`. O(n) complexity.

To match the documentation suggestion above.

```suggestion
    Removes duplicate strings from the `list`. O(n log n) complexity.
```
