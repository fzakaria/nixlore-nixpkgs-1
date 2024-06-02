From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sun, 02 Jun 2024 14:59:05 +0000
Message-ID: <316457.rc1623467176@nixpkgs.nixlore.dev>
In-Reply-To: <316457.rc1623260832@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.rc1623260832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623467176
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix

Also putting it in extraConfigBeforePlugins (with the home-manager tmux disabled) doesn't make it run either 🤔 


Edit: @o0th Adding that rtpFilePath made it work again!

In fact, I just noticed in my `./pkgs/tmux-nova` file in my flake actually included the same variable in it aswell. I should've noticed that the moment it stopped working 😅 
![image](https://github.com/NixOS/nixpkgs/assets/7191115/3e7cef79-6921-427d-8483-34b5dd19617c)
