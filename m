From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 07:56:35 +0000
Message-ID: <421104.rc2176727158@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2176314738@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2176314738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176727158
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -313,61 +313,52 @@ If the related change is essential for the contribution at hand, make clear why
> [...]
>  You should pay extra attention to make sure the addition doesn't go against the idea of the original PR and would not be opposed by the author.
> 
> -
> -
>  Please see the discussion in [GitHub nixpkgs issue #321665](https://github.com/NixOS/nixpkgs/issues/321665) for information on how to proceed to be granted this level of access.
> 
> -In a case a contributor definitively leaves the Nix community, they should create an issue or post on [Discourse](https://discourse.nixos.org) with references of packages and modules they maintain so the maintainership can be taken over by other contributors.
> +In a case a contributor leaves the Nix community, they should create an issue or post on [Discourse](https://discourse.nixos.org) with references to packages and modules they maintain so they can be taken over by other contributors.

Once I rewrite this to first person... it becomes immediately clear that this is entirely the wrong place for this, too. This is under the "how to merge PRs yourself" header...

This should probably be in the maintainers section instead.

I will rephrase it here and then we can move it later.
