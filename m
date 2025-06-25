From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Wed, 25 Jun 2025 00:46:19 +0000
Message-ID: <419690.rc2165214839@nixpkgs.nixlore.dev>
In-Reply-To: <419690.patch.129709a08292@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.patch.129709a08292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2165214839
X-GitHub-Login: llakala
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

Could we link to an "example PR", where someone used `nixpkgs-merge-bot` to merge a PR? With consent from the demonstrator, of course.
