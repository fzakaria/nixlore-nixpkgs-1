From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 08:34:35 +0000
Message-ID: <412746.rc2118883232@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2118260050@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2118260050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118883232
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -189,62 +190,83 @@ rec {
> [...]
> +    ```
> +
> +    # Examples
> +
> +    ## `pkgs.callPackage`
> +
> +    The most common use for this is the `pkgs.callPackage` function that `pkgs`
> +    as the `defaultArgs`. See the documentation of that function for examples.

Fixed.
