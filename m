From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Document stability guarantee
Date: Wed, 03 Jul 2024 02:31:56 +0000
Message-ID: <322733.rc1663397343@nixpkgs.nixlore.dev>
In-Reply-To: <322733.rc1657970150@nixpkgs.nixlore.dev>
References: <322733@nixpkgs.nixlore.dev> <322733.rc1657970150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322733#discussion_r1663397343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -57,6 +57,17 @@ Don't have multiple changes in one PR, instead split it up into multiple ones.
> [...]
> +
> +`lib` is the effective standard library for Nix, both for Nixpkgs and third-parties.
> +Because of that it's important to make sure that the interface isn't changed in a breaking way.
> +
> +The only exceptions are:
> +- Breaking changes to interfaces that aren't in a release yet
> +- Breaking changes that are unlikely to cause problems for users
> +- Removal of functions that have been deprecated for at least one release

They can be removed immediately following the release branch-off, so that the release will have the warning, while the next one won't, I'll clarify this.
