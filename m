From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 16:45:18 +0000
Message-ID: <294194.rc1518623230@nixpkgs.nixlore.dev>
In-Reply-To: <294194.rc1518298218@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.rc1518298218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518623230
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> +
> +    # Inputs
> +
> +    1. `newScope` (`AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a`)
> +
> +       A function that takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
> +
> +       Typical values are `callPackageWith` or `(makeScope callPackageWith f).newScope`.

Reworded it slightly anyway, please check.
