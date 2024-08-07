From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 07 Aug 2024 00:39:13 +0000
Message-ID: <301350.rc1706246442@nixpkgs.nixlore.dev>
In-Reply-To: <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.patch.b0b3172fb409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706246442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/default.nix b/pkgs/build-support/replace-vars/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  Attribute arguments:
> +
> +  - `path`: A [string-like value](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.strings.isStringLike) of a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path).
> +
> +  - `attrs`: each entry in this set corresponds to a `--subst-var-by` entry in `substitute`.
> +    See https://nixos.org/manual/nixpkgs/stable/#fun-substitute
> +
> +  Example:

```suggestion
  # Example
```

This isn't 100% conform with the doc conventions, but we're not rendering this file anyways, [for now](https://github.com/nix-community/nixdoc/issues/21).
