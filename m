From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sat, 24 Aug 2024 20:10:50 +0000
Message-ID: <331384.rc1730122264@nixpkgs.nixlore.dev>
In-Reply-To: <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730122264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1209,6 +1246,41 @@ rec {
> [...]
> +      data
> +    ```
> +    :::
> +
> +    # Type
> +    ```
> +    mapDataRecursiveCond :: (AttrSet -> Bool) -> ([String] -> a -> b) -> Data -> Data
> +    ```

Please document the `cond` parameter.
You could probably borrow this from another function.
IIUC a return value of `false` describes the leaves, and the leaves are where `f` is applied.
