From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 17:56:21 +0000
Message-ID: <294194.rc1518634335@nixpkgs.nixlore.dev>
In-Reply-To: <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518634335
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,127 @@ rec {
> [...]
> +
> +    - `newScope` (`AttrSet -> scope`)
> +
> +      Takes an attribute set `attrs` and returns a scope that extends the original scope.
> +
> +    - `overrideScope` (`(AttrSet -> AttrSet) -> scope`)
> +
> +      Takes a function `g` like the argument `f` to `makeScope`, and returns a new scope where values returned by the original `f` are overriddne with values returned by `g`.

typo: overridne
