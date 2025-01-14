From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-which-key: init at 0-unstable-2024-06-08
Date: Tue, 14 Jan 2025 20:54:24 +0000
Message-ID: <372455.c2591083514@nixpkgs.nixlore.dev>
In-Reply-To: <372455@nixpkgs.nixlore.dev>
References: <372455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372455#issuecomment-2591083514
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst Sorry for the delay! I was having some trouble with the package building but I got the issues sorted out. (turned out it was related to the accompanying [home-manager module](https://github.com/alexwforsythe/tmux-which-key/blob/71b119ddf46342fd49699722c50fdfe054722ab0/nix/home-manager.nix) was using the native build inputs, I went and changed it on my local version of the module).
