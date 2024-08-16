From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: document pkgs.python3packages.toPythonModule
Date: Fri, 16 Aug 2024 08:09:26 +0000
Message-ID: <333450.rc1719508843@nixpkgs.nixlore.dev>
In-Reply-To: <333450.rc1718185500@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev> <333450.rc1718185500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450#discussion_r1719508843
X-GitHub-Login: hsjobeki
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

Could not make it work with opencv. Could you provde a working example if you don't like the home-assistant one. Opencv is not trivial or am i missing something ?
