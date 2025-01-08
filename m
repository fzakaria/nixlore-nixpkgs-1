From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Wed, 08 Jan 2025 12:36:26 +0000
Message-ID: <364620.rc1907119299@nixpkgs.nixlore.dev>
In-Reply-To: <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1907119299
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1107,6 +1107,48 @@ rec {
> [...]
> +    :::{.example}
> +    ## `lib.types.mergeTypes` usage example
> +    ```nix
> +    let
> +      enumAB = lib.types.enum ["A" "B"];
> +      enumXY = lib.types.enum ["X" "Y"];
> +      merged = lib.types.mergeTypes enumAB enumXY; # -> enum [ "A" "B" "X" "Y" ]
> +    =>

Examples should be syntactically valid, see also https://github.com/NixOS/nixpkgs/tree/master/doc#provide-self-contained-examples
