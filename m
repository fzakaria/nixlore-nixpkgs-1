From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 14:47:44 +0000
Message-ID: <323549.rc1660195348@nixpkgs.nixlore.dev>
In-Reply-To: <323549.rc1660173291@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev> <323549.rc1660173291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#discussion_r1660195348
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -403,6 +403,45 @@ rec {
> [...]
>  
> +  /**
> +    Map, removing null values.
> +
> +    # Type
> +
> +    ```
> +    filterMap :: (a -> [b]) -> [a] -> [b]

indeed, I copied it as a skeleton for the doc and forgot to update. Forced pushed a fix.
