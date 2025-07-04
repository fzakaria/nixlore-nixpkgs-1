From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: init lists.uniqueStrings
Date: Fri, 04 Jul 2025 13:03:58 +0000
Message-ID: <355616.rc2185323405@nixpkgs.nixlore.dev>
In-Reply-To: <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
References: <355616@nixpkgs.nixlore.dev> <355616.patch.78ac637056ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355616#discussion_r2185323405
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1864,6 +1868,44 @@ rec {
>    */
>    unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
>  
> +  /**
> +    Removes duplicate strings from the `list`. O(n log n) complexity.
> +
> +    :::{.note}
> +    Order is not preserved

```suggestion
    Order is not preserved.
```

I don't think the first line is special?
