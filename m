From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sun, 01 Jun 2025 18:23:57 +0000
Message-ID: <412746.rc2119397587@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2119397587
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -164,9 +164,54 @@ in
> [...]
> +    `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
> +
> +    # Inputs (positional)
> +
> +    - `funcOrPath` - `(AttrSet -> a) | Path`
> +
> +      Either a function that is expected to build a package from the given attribute set
> +      or a file that returns such a function when imported.

```suggestion
      Either a function that is expected to build a package from the given attribute set or a file that returns such a function when imported.
```
