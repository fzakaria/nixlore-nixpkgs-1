From: "z0w13" <z0w13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.catppuccin: resulting derivation is older version than version specified in nixpkgs-unstable
Date: Wed, 26 Feb 2025 13:57:08 +0000
Message-ID: <385119.c2685104755@nixpkgs.nixlore.dev>
In-Reply-To: <385119@nixpkgs.nixlore.dev>
References: <385119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385119#issuecomment-2685104755
X-GitHub-Login: z0w13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tried directly on the installation live CD and observe this issue on there as well using 
```sh
nix build -L github:NixOS/nixpkgs/nixpkgs-unstable#tmuxPlugins.catppuccin
```

![Image](https://github.com/user-attachments/assets/d1821d7f-397f-45d8-9268-26ef57ebf4a6)

Can you check that there's no `.sh` files in `/nix/store/yj0nvanw8c4srf3dparha44dgz8acijw-tmuxplugin-catppuccin-2.1.2/share/tmux-plugins/catppuccin/status`? Those were replaced by native tmux config files in [v0.4.0](https://github.com/catppuccin/tmux/releases/tag/v0.4.0) of catppuccin/tmux
