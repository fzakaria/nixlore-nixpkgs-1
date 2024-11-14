From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Thu, 14 Nov 2024 23:04:02 +0000
Message-ID: <355484.rc1842992431@nixpkgs.nixlore.dev>
In-Reply-To: <355484.rc1842850607@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.rc1842850607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1842992431
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-worktree-switcher/package.nix b/pkgs/by-name/gi/git-worktree-switcher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mateusauler/git-worktree-switcher";
> +    description = "Switch between git worktrees with speed.";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ jiriks74 ];

Fixed in 7c2dda4abd2b5cef40276badf4f57dd391bc209f
