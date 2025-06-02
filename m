From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Mon, 02 Jun 2025 07:34:42 +0000
Message-ID: <412746.rc2120305023@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2119391236@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2119391236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2120305023
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -189,62 +190,76 @@ rec {
> [...]
> +    See the documentation of that function for examples.
> +
> +    ## Contrived
> +
> +    :::{.example}
> +    ## Create a custom `callPackage` function
> +
> +      This custom `callPackage` will call whichever function (or file with a function) passed to it with `libfoo` and `libbar` in the function arguments.

Fixed.
