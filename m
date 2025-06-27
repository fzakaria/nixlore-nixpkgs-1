From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Fri, 27 Jun 2025 18:25:13 +0000
Message-ID: <419690.rc2172634749@nixpkgs.nixlore.dev>
In-Reply-To: <419690.patch.129709a08292@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.patch.129709a08292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2172634749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -58,10 +58,34 @@ person as a reviewer, and then waiting a week for a reaction.
> [...]
> +Examples: [#397273](https://github.com/NixOS/nixpkgs/pull/397273#issuecomment-2789382120) and [#377027](https://github.com/NixOS/nixpkgs/pull/377027#issuecomment-2614510869)
> +
> +New maintainers will automatically get invited to join the [NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) GitHub team.
> +By joining it you will get some triaging rights in the nixpkgs repository, like the ability to close and reopen issues made by others, and managing labels.
> +However, the GitHub team invite is usually only sent by email, and is only valid for one week!
> +Should it expire, please ask for a re-invite in the [GitHub org owners help desk Matrix channel](https://matrix.to/#/#org_owners:nixos.org).
> +
> +#### Unofficial maintainer tooling

This is now h4 below h2, should it be h3 instead?

```suggestion
### Unofficial maintainer tooling
```

(still a bit odd to have only single sub-header - do we need a h3 for "official maintainer tooling" as well?)
