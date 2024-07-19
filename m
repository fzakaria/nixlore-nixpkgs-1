From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Fri, 19 Jul 2024 19:47:39 +0000
Message-ID: <324894.rc1684914481@nixpkgs.nixlore.dev>
In-Reply-To: <324894.rc1684909178@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.rc1684909178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1684914481
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      selenium
> +      waitress
> +      xvfbwrapper
> +
> +      # For `undetected_chromedriver`
> +      looseversion
> +      requests
> +      websockets

These are for the [altered version](https://github.com/FlareSolverr/FlareSolverr/tree/master/src/undetected_chromedriver) of the `undetected-chromedriver` package that the FlareSolverr folk maintain. The [original one](https://github.com/ultrafunkamsterdam/undetected-chromedriver/) packaged in this PR is used to create the `undetected-chromedriver` binary, which is then used by that altered version of the library.
