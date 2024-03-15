From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use vim instead of nano
Date: Fri, 15 Mar 2024 12:03:40 +0000
Message-ID: <296088.c1999516982@nixpkgs.nixlore.dev>
In-Reply-To: <296088@nixpkgs.nixlore.dev>
References: <296088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296088#issuecomment-1999516982
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only does this leave existing users without a default editor for those who disabled neovim, but also breaks behavior for those who also have vi(m) on their system.

If having nano on your personal systems causes you concern, there's always
```nix
programs.nano.enable = false;
```

If you have a serious proposal to change the default editor, please make one that fits reasonable criteria mentioned above (non-modal editing, small closure size, self-explanatory keybinds), and ensure to consider existing users, but I don't think we should be entertaining joke PRs.
