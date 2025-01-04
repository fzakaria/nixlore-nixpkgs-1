From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:36:53 +0000
Message-ID: <370895.rc1903123155@nixpkgs.nixlore.dev>
In-Reply-To: <370895.patch.fcff431ba53a@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev> <370895.patch.fcff431ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#discussion_r1903123155
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
> @@ -6,13 +6,12 @@
> [...]
> -  git,
> +  gitMinimal,
>    glibcLocales,
>    go,
>    nodejs,
>    perl,
>    cabal-install,
> -  testers,

This is the reason why the git balance between added and removed lines is not 0. This parameter was not used, so I removed it.
