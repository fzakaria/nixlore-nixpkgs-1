From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Mon, 14 Jul 2025 08:34:28 +0000
Message-ID: <424872.rc2204216442@nixpkgs.nixlore.dev>
In-Reply-To: <424872.rc2203522809@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev> <424872.rc2203522809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872#discussion_r2204216442
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/README.md b/ci/github-script/README.md
> @@ -0,0 +1,13 @@
> +# GitHub specific CI scripts
> +
> +This folder contains `actions/github-script`-based JavaScript code.
> +It provides a `nix-shell` environment to run and test these actions locally.
> +
> +To run any of the scripts locally:
> +
> +- Provide `gh` on `PATH` and make sure it's authenticated.

Added `gh` to the shell.
