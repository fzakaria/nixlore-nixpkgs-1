From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 06 Sep 2025 07:40:55 +0000
Message-ID: <363992.rc2326612520@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc1878608590@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc1878608590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2326612520
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,436 @@
> [...]
> +
> +  # To the person reading this wondering what is going on here, this is what
> +  # happens when a build process relies on Git. Normally you would use `fetchgit`
> +  # with `leaveDotGit = true`, however that leads to reproducibility issues, so
> +  # instead we create our own Git repo with a single commit.
> +  #
> +  # `surfer` (the build tool made for zen-browser) uses git to read the latest
> +  # HEAD commit, `git apply`, and likely a few other operations.

And I am actually encouraging for people to add their work to my branch and to spit this up into seperate prs in my branch so this can get merged with the more work.
