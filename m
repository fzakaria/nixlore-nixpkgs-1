From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README.md: expand section on maintainer tooling
Date: Wed, 25 Jun 2025 02:22:12 +0000
Message-ID: <419690.rc2165376908@nixpkgs.nixlore.dev>
In-Reply-To: <419690.rc2165242493@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev> <419690.rc2165242493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690#discussion_r2165376908
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -58,10 +58,35 @@ person as a reviewer, and then waiting a week for a reaction.
> [...]
> +New maintainers will automatically get invited to join the [NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) GitHub team.
> +By joining it you will get some triaging rights in the nixpkgs repository, like the ability to add and remove labels.
> +However, the GitHub team invite is usually only sent by email and is only valid for one week!
> +Should it expire please ask for a re-invite in the [GitHub org owners help desk Matrix channel](https://matrix.to/#/#org_owners:nixos.org).
> +
> +[zh.fail](https://zh.fail/failed/overview.html) tracks all package build failures on `master` grouped by maintainer.
> +Alternatively the nixpkgs CI [hydra.nixos.org](https://hydra.nixos.org/) allows you to star any job whose status you care about.
> +This results in a dashboard with an overview of all starred jobs. Example: [hydra.nixos.org/dashboard/pbsds](https://hydra.nixos.org/dashboard/pbsds@hotmail.com)

The "Next check" badge reveals https://git.helsinki.tools/janne.hess/zhf. 

(off-topic) @dasJ do you think zh.fail could track multiple jobsets like nix-review-tools-reports does? Would it also make sense to migrate the repo to the nixos github org or do you prefer to keep it where it currently is? EDIT: I thought zh.fail was official :sweat_smile:
