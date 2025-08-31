From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrsToListRecursive(Cond) function
Date: Sun, 31 Aug 2025 10:16:02 +0000
Message-ID: <395160.rc2312389601@nixpkgs.nixlore.dev>
In-Reply-To: <395160.rc2312368066@nixpkgs.nixlore.dev>
References: <395160@nixpkgs.nixlore.dev> <395160.rc2312368066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395160#discussion_r2312389601
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1185,6 +1186,125 @@ rec {
>      in
>      recurse [ ] set;
>  
> +  /**
> +    Apply a function to each leaf (non‐attribute‐set attribute) of a tree built
> +    out nested attribute sets, returning the results of the function as a list,
> +    ordered lexicographically by their attribute paths.

The former actually feels like it has a more natural flow to it and so I applied it to the `mapAttrsToListRecursiveCond` documentation as well.
