From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Mon, 30 Jun 2025 07:29:02 +0000
Message-ID: <419690.rc2174410840@nixpkgs.nixlore.dev>
In-Reply-To: <419690.rc2165938042@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.rc2165938042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2174410840
X-GitHub-Login: wolfgangwalther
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

> It would be good to also clarify that submitters should still actively try to notify the appropriate people, because e.g. if they're just changing metadata for a package that doesn't result in a rebuild, there's a good chance CI won't be able to tell who to notify.

FWIW, I am looking into making pings work without rebuilds as well. But not there, yet.
