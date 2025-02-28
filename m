From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Fri, 28 Feb 2025 08:04:13 +0000
Message-ID: <382957.c2689985094@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2689985094
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use git-fzf script and alt-m is mapped to merge:
```
		--bind="alt-m:execute(git merge \$($get_selected_branch))" \
```

But it is also mapped to change my workspace in my hyprland config. 

```
bind = ALT, M, workspace, 1
```

So, looks like It got merged when I was changing the workspace. I should nuke that mapping from git-fzf to prevent further accidents.

https://github.com/hakan-demirli/dotfiles/blob/8b5cda31db2b5de9a86561d40052f7ff30f537c8/.config/hypr/hyprland.conf#L83
https://github.com/hakan-demirli/dotfiles/blob/8b5cda31db2b5de9a86561d40052f7ff30f537c8/.local/bin/fzf_git_branches#L40
