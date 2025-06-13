From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 13 Jun 2025 14:16:41 +0000
Message-ID: <416459.rc2145198594@nixpkgs.nixlore.dev>
In-Reply-To: <416459.rc2145195460@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev> <416459.rc2145195460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#discussion_r2145198594
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -186,6 +186,20 @@ with lib.maintainers;
> [...]
> +      infinisil
> +      mic92
> +      philiptaron
> +      wolfgangwalther
> +      zowoq
> +    ];
> +    githubTeams = [ "Nixpkgs-CI" ];
> +    scope = "Maintain Nixpkgs' Continuous Integration, including GitHub Actions.";

Not really my intent. It's more meant as `.github/...` and `ci/`, where I consider the latter to eventually be "forge-agnostic" CI (at some point in the future).
