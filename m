From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Mon, 02 Jun 2025 07:34:37 +0000
Message-ID: <412746.rc2120304906@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2119389781@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2119389781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2120304906
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -189,62 +190,76 @@ rec {
> [...]
> +    - `funcOrPath` - `((AttrSet -> a) | Path)`
> +
> +      Either a function that is expected to build a package from the given attribute set or a file that returns such a function when imported.
> +
> +    - `args` - `AttrSet`
> +
> +      Arguments that will be passed to the function. These are merged with `defaultArgs`.
> +      Attributes in `args` override or extend those of `defaultArgs`.

Fixed.
