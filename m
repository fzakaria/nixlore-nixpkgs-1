From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Wed, 25 Jun 2025 07:12:24 +0000
Message-ID: <419690.rc2165972258@nixpkgs.nixlore.dev>
In-Reply-To: <419690.rc2165214839@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.rc2165214839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2165972258
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -58,10 +58,35 @@ person as a reviewer, and then waiting a week for a reaction.
> [...]
> +## Tools for maintainers
>  
> -When a pull request is made against a package, OfBorg will notify the
> -appropriate maintainer(s).
> +When a pull request is made against a package, nixpkgs CI will notify the
> +appropriate maintainer(s) based on the package names listed in the commit titles.
> +
> +Maintainers can also invoke the [nixpkgs-merge-bot](https://github.com/nixos/nixpkgs-merge-bot)

Feel free to link to #397273 (created by @r-ryantm) and/or (if it's fine for @alyssais) to #377027 (created by a committer)
