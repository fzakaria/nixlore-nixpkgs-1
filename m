From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Tue, 17 Jun 2025 21:43:54 +0000
Message-ID: <412746.rc2153221423@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2153221423
X-GitHub-Login: hsjobeki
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
> +      This custom `callPackage` will call the function (or file with a function) that is passed to it with `libfoo` and `libbar` in the function arguments.

Indentation seems off. Here and in other places. There is no indentation necessary. It would only wrap all the indented stuff here in another codeblock
