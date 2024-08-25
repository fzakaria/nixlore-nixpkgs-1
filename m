From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sun, 25 Aug 2024 01:52:56 +0000
Message-ID: <331384.rc1730194257@nixpkgs.nixlore.dev>
In-Reply-To: <331384.rc1730122264@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.rc1730122264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730194257
X-GitHub-Login: infinisil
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

That would fit well into an `Inputs` section as also mentioned [here](https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730194138)
