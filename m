From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sat, 31 May 2025 21:13:13 +0000
Message-ID: <412746.rc2118260050@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118260050
X-GitHub-Login: roberth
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

```suggestion
    The most common use for this is the `pkgs.callPackage` function that uses `pkgs` as the `defaultArgs`.
    See the documentation of that function for examples.
```
