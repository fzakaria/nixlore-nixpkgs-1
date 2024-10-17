From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 17 Oct 2024 17:15:26 +0000
Message-ID: <347222.rc1805138293@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1804691332@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1804691332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1805138293
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,411 @@
> [...]
> +
> +  # To the person reading this wondering what is going on here, this is what
> +  # happens when a build process relies on Git. Normally you would use `fetchgit`
> +  # with `leaveDotGit = true`, however that leads to reproducibility issues, so
> +  # instead we create our own Git repo with a single commit.
> +  #
> +  # `surfer` (the build tool made for zen-browser) uses git to read the latest
> +  # HEAD commit, `git apply`, and likely a few other operations.

Further discussed in this thread: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792264482
