From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Mon, 14 Jul 2025 08:31:26 +0000
Message-ID: <424872.rc2204210551@nixpkgs.nixlore.dev>
In-Reply-To: <424872.rc2203530070@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev> <424872.rc2203530070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872#discussion_r2204210551
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/run b/ci/github-script/run
> @@ -0,0 +1,67 @@
> [...]
> +
> +program
> +  .command('labels')
> +  .description('Manage labels on pull requests.')
> +  .argument('<owner>', 'Owner of the GitHub repository to label (Example: NixOS)')
> +  .argument('<repo>', 'Name of the GitHub repository to label (Example: nixpkgs)')
> +  .argument('[pr]', 'Number of the Pull Request to label')
> +  .option('--no-dry', 'Make actual modifications', true)

Correct, no need for the default here. I came here by trial-and-error, good catch.
