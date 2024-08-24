From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Sat, 24 Aug 2024 20:11:56 +0000
Message-ID: <331384.rc1730122466@nixpkgs.nixlore.dev>
In-Reply-To: <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev> <331384.patch.806198160b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#discussion_r1730122466
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1209,6 +1246,41 @@ rec {
> [...]
> +
> +    Map derivations to their `name` attribute.
> +    Derivatons are identified as attribute sets that contain `{ type = "derivation"; }`.
> +    ```nix
> +    mapDataRecursiveCond
> +      (as: !(as ? "type" && as.type == "derivation"))
> +      (x: x.name)
> +      data

A complete example, including a value for `data` and the evaluation result would be helpful.
