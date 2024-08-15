From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: document pkgs.python3packages.toPythonModule
Date: Thu, 15 Aug 2024 09:30:19 +0000
Message-ID: <333450.rc1718185500@nixpkgs.nixlore.dev>
In-Reply-To: <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev> <333450.patch.dda6089b372d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450#discussion_r1718185500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -61,7 +61,43 @@ let
> [...]
> +    # Type
> +    ```
> +    derivation -> derivation
> +    ```
> +
> +    # Example
> +    :::{.example}
> +    ## Using `toPythonModule` to provide `home-assistant` as a library to a python script.

home-assistant is a terrible example as it is really complex and complicated. Please use something easy like opencv from https://github.com/NixOS/nixpkgs/blob/e1aa35d8b10b4e63ca2901383c401de8545275fb/doc/languages-frameworks/python.section.md#topythonmodule-function-topythonmodule-function
