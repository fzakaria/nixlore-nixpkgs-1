From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Thu, 14 Nov 2024 20:39:19 +0000
Message-ID: <355484.rc1842860622@nixpkgs.nixlore.dev>
In-Reply-To: <355484.rc1842550658@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.rc1842550658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1842860622
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-worktree-switcher/package.nix b/pkgs/by-name/gi/git-worktree-switcher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    }
> +
> +    installShellCompletion --zsh completions/_wt_completion
> +    installShellCompletion --bash completions/wt_completion
> +    installShellCompletion --fish completions/wt.fish
> +  '';
> +
> +  meta = with lib; {

> What should I use instead then? I haven't found much documentation about this.

See FliegendeWurst's proposed changes
