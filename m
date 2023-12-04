From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Mon, 04 Dec 2023 22:26:06 +0000
Message-ID: <272083.rc1414581921@nixpkgs.nixlore.dev>
In-Reply-To: <272083.rc1414418800@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.rc1414418800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1414581921
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,24 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +  - Names should be as self-explanatory as possible
> +  - Names should be as consistent as possible with the rest of `lib`
> +  - If there's no obvious best name, include the alternatives you considered
> +- Documentation: Update the reference documentation to reflect the change
> +  - Add links to related functions
> +- Tests: Add reasonable test coverage for the change
> +- Clean code: Name variables well and add code comments if it's not self-explanatory
> +

Just opened https://github.com/NixOS/nix.dev/pull/824 because that wiki page is pretty good imo :)
