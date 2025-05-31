From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add documentation for `mkOverride`
Date: Sat, 31 May 2025 21:13:35 +0000
Message-ID: <412746.rc2118260448@nixpkgs.nixlore.dev>
In-Reply-To: <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev> <412746.patch.0a7e3cfa0e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746#discussion_r2118260448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -189,62 +190,83 @@ rec {
> [...]
> -    Call the package function in the file `fn` with the required
> -    arguments automatically.  The function is called with the
> -    arguments `args`, but any missing arguments are obtained from
> -    `autoArgs`.  This function is intended to be partially
> -    parameterised, e.g.,
> +    Call the function (or the function within the file) `funcOrPath` with `defaultArgs`,
> +    which can be overridden by `args`. This function is intended to be partially
> +    parameterised / curried (see examples).

Please use a sentence per line, as per docs team recommendations.
