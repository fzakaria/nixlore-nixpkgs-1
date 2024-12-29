From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Sun, 29 Dec 2024 14:48:45 +0000
Message-ID: <369146.rc1899144937@nixpkgs.nixlore.dev>
In-Reply-To: <369146.patch.b9bcf7c5fd29@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev> <369146.patch.b9bcf7c5fd29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#discussion_r1899144937
X-GitHub-Login: 9ary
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

I am very confused by the type syntax, I'll need help to get this right (this is currently a copy-paste of `mapAttrsToList`).
