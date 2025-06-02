From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Mon, 02 Jun 2025 07:34:33 +0000
Message-ID: <412746.rc2120304775@nixpkgs.nixlore.dev>
In-Reply-To: <412746.rc2119389393@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.rc2119389393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2120304775
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -189,62 +190,76 @@ rec {
> [...]
> +
> +    # Inputs (positional)
> +
> +    - `defaultArgs` - `AttrSet`
> +
> +      Default
> +
> +    - `funcOrPath` - `((AttrSet -> a) | Path)`

Fixed.
