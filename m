From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Wed, 25 Jun 2025 07:20:02 +0000
Message-ID: <419690.rc2165987578@nixpkgs.nixlore.dev>
In-Reply-To: <419690.rc2165938042@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.rc2165938042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2165987578
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -58,10 +58,33 @@ person as a reviewer, and then waiting a week for a reaction.
> [...]
>  
> -### Tools for maintainers
> +## Tools for maintainers
>  
> -When a pull request is made against a package, OfBorg will notify the
> -appropriate maintainer(s).
> +When a pull request is made against a package, nixpkgs CI will notify the
> +appropriate maintainer(s) based on the package names listed in the commit titles.

That explains the new `meta.maintainersPosition`. However it is not perfect just like its brother `meta.position`, and even have different overriding semantics. more context in https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2982577523
