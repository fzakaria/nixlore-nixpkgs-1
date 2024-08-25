From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sun, 25 Aug 2024 01:48:07 +0000
Message-ID: <331384.rc1730193806@nixpkgs.nixlore.dev>
In-Reply-To: <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730193806
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1161,6 +1164,37 @@ rec {
>      ```
>      :::
>  
> +    :::{#map-attrs-recursive-example-list .example}
> +    # Map over leaf attributes with lists

This example doesn't match for `mapAttrsRecursive` anymore
