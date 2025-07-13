From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Sun, 13 Jul 2025 21:03:17 +0000
Message-ID: <424872.rc2203522809@nixpkgs.nixlore.dev>
In-Reply-To: <424872.patch.cdd1931ace63@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev> <424872.patch.cdd1931ace63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872#discussion_r2203522809
X-GitHub-Login: MattSturgeon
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

Maybe we should provide `gh` in the shell... If it's a dependency.

The user will still need to setup their auth, but at least they won't have to separately _install_\* it if they don't want to.

\*Or separately enter an additional shell
