From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Mon, 03 Jun 2024 04:29:20 +0000
Message-ID: <316457.rc1623769753@nixpkgs.nixlore.dev>
In-Reply-To: <316457.rc1623260832@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.rc1623260832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623769753
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix

> I'd hope that the extraConfig in HM's programs.tmux.plugins is executed before running the plugin... You could check that by looking in your .tmux.conf

@Nydragon Ah yeah, I did take a look at my tmux config from HM and found that it does actually put the extra configs before actually running the plugins; so that isn't the issue there.


> And you could review the changes & approve, might make someone with write access more likely to check out and approve this pr

Hey how do I do that exactly? Ngl I haven't really used this feature of Github before 😅
