From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 18:27:46 +0000
Message-ID: <294194.rc1518640774@nixpkgs.nixlore.dev>
In-Reply-To: <294194.rc1518633737@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.rc1518633737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518640774
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,127 @@ rec {
> [...]
> +
> +    `makeScope` returns an attribute set of a form called `scope`, which also contains the final attributes produced by `f`:
> +
> +    ```
> +    scope :: {
> +      callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
> +      newScope = AttrSet -> scope
> +      overrideScope = (AttrSet -> AttrSet) -> scope

Oh thanks, good catch!
