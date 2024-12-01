From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-worktree-switcher: init at 0.2.4
Date: Sun, 01 Dec 2024 20:13:41 +0000
Message-ID: <355484.rc1865002317@nixpkgs.nixlore.dev>
In-Reply-To: <355484.patch.17121bf6202f@nixpkgs.nixlore.dev>
References: <355484@nixpkgs.nixlore.dev> <355484.patch.17121bf6202f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355484#discussion_r1865002317
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-worktree-switcher/package.nix b/pkgs/by-name/gi/git-worktree-switcher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    installShellFiles
> +  ];
> +
> +  patches = [
> +    ./disable-update.patch # Disable update and auto update functionality
> +    ./add_list_option.patch # Add `list` option to be more intuitive (`git worktree list`)

I don't think we should add functionality to a program via a patch in nixpkgs, could you send this upstream?
