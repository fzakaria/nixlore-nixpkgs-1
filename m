From: "ndom91" <ndom91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tmuxPlugins.tmux-window-name: init at unstable
Date: Wed, 19 Jun 2024 14:15:44 +0000
Message-ID: <296174.c2178830105@nixpkgs.nixlore.dev>
In-Reply-To: <296174@nixpkgs.nixlore.dev>
References: <296174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296174#issuecomment-2178830105
X-GitHub-Login: ndom91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @ndom91 did you ever figure out how to finish this PR ? I am new to nix, trying to port my terminal setup and very sad not to find this tmux plugin :D

Hey @jeantil yeah so I got it up and running in my system basically just with the above mentioned setup. Here are the finals:

- [tmux-window-name](https://github.com/ndom91/nixos-config/blob/main/modules/home-manager/tmux.nix#L3-L34)
- And the using it below in [that same file](https://github.com/ndom91/nixos-config/blob/main/modules/home-manager/tmux.nix#L46-L54).
