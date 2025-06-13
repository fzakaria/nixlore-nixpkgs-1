From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 13 Jun 2025 14:15:00 +0000
Message-ID: <416459.rc2145195460@nixpkgs.nixlore.dev>
In-Reply-To: <416459.patch.ec9986a919dd@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev> <416459.patch.ec9986a919dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#discussion_r2145195460
X-GitHub-Login: Aleksanaa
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

That sounds like including ofborg and hydra?
