From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Sun, 08 Dec 2024 14:08:34 +0000
Message-ID: <355484.rc1874837423@nixpkgs.nixlore.dev>
In-Reply-To: <355484.rc1865004550@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.rc1865004550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1874837423
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git-worktree-switcher.nix b/nixos/modules/programs/git-worktree-switcher.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +let
> +  prg = config.programs;
> +  cfg = prg.git-worktree-switcher;
> +
> +  initScript = ''
> +    eval "$(command ${pkgs.git-worktree-switcher}/bin/wt init $(basename $SHELL))"

Fair enough. I just used what upstream docs said as I'm not familiar with `fish`. I'll look into implementing this fix on my laptop shortly.
