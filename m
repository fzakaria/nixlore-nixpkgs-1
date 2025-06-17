From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Tue, 17 Jun 2025 21:45:56 +0000
Message-ID: <412746.rc2153223689@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2153223689
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -164,9 +164,50 @@ in
> [...]
> -  # obtained `pkgs` or `buildPackages` and their `xorg` package sets. Use
> -  # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
> +  /**
> +    We use `callPackage' to be able to omit function arguments that can be obtained `pkgs` or `buildPackages` and their `xorg` package sets. Use `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
> +
> +    # Inputs (positional)
> +
> +    - `funcOrPath` - `(AttrSet -> a) | Path`

I think the convention was 

- 'name' ( type) : description

Which was already used in.other places in this pr and in lib.
