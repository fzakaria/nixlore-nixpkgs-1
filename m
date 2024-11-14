From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Thu, 14 Nov 2024 16:31:21 +0000
Message-ID: <355484.rc1842548196@nixpkgs.nixlore.dev>
In-Reply-To: <355484.patch.3318aa52de01@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.patch.3318aa52de01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1842548196
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git-worktree-switcher.nix b/nixos/modules/programs/git-worktree-switcher.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ...
> +}:
> +
> +let
> +  prg = config.programs;
> +  cfg = prg.git-worktree-switcher;
> +
> +  bashInitScript = ''

This seems awfully redundant. I think we can just have one init script with the shell name substituted in
