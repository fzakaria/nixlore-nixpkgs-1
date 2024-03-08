From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Fri, 08 Mar 2024 21:34:16 +0000
Message-ID: <294194.rc1518324375@nixpkgs.nixlore.dev>
In-Reply-To: <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.patch.7ef639893470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518324375
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> +
> +       A function that takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
> +
> +       Typical values are `callPackageWith` or `(makeScope callPackageWith f).newScope`.
> +
> +    2. `f` (`AttrSet -> AttrSet`)
> +
> +       A function that takes an attribute set as returned by `makeScope newScope f` (a "scope") and returns any attribute set.

Maybe should say that the argument here is the "self" of the attribute set.
