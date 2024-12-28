From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 03:55:37 +0000
Message-ID: <368656.rc1898786330@nixpkgs.nixlore.dev>
In-Reply-To: <368656.r2524469756@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.r2524469756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898786330
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/unreproducible_package.yml b/.github/ISSUE_TEMPLATE/unreproducible_package.yml
> @@ -0,0 +1,180 @@
> [...]
> +
> +        This step will build the package. Specific arguments are passed to the command
> +        to keep the build artifacts so we can compare them in case of differences.
> +
> +        Execute the following command:
> +
> +        ```
> +        nix-build '<nixpkgs>' -A <package> && nix-build '<nixpkgs>' -A <package> --check --keep-failed

I think this can be quite confusing as `<nixpkgs>` can be easily misread as `<package>`...
