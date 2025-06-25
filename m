From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Wed, 25 Jun 2025 07:44:49 +0000
Message-ID: <419690.rc2166033951@nixpkgs.nixlore.dev>
In-Reply-To: <419690.rc2165819252@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.rc2165819252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2166033951
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -58,10 +58,33 @@ person as a reviewer, and then waiting a week for a reaction.
> [...]
> +[asymmetric/nixpkgs-update-notifier](https://github.com/asymmetric/nixpkgs-update-notifier) is a matrix
> +bot that scrapes the [nixpkgs-update logs](https://nixpkgs-update-logs.nix-community.org/) and notifies
> +you if nixpkgs-update/@r-ryantm fails to update any of the packages you've subscribed to.
> +
> +[repology.org](https://repology.org) tracks and compares the versions of packages between various package repositories, letting you know what packages may be out of date or insecure.
> +You can view what packages a specific maintainer maintains and subscribe to updates with atom/rss. Example: [repology.org/maintainer/pbsds](https://repology.org/maintainer/pbsds%40hotmail.com).
> +
> +[nixpk.gs/pr-tracker](https://nixpk.gs/pr-tracker.html) and [nixpkgs-tracker.ocfox.me](https://nixpkgs-tracker.ocfox.me/)

I remember it chocking maybe a year or more ago during some CVE event, but also I remember you back then following up with changes to handle it going forward. I put it first due to its IMO superior presentation
