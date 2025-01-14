From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-which-key: init at 0-unstable-2024-06-08
Date: Tue, 14 Jan 2025 01:23:38 +0000
Message-ID: <372455.c2588559250@nixpkgs.nixlore.dev>
In-Reply-To: <372455@nixpkgs.nixlore.dev>
References: <372455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372455#issuecomment-2588559250
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm.. currently running into an issue with getting the plugin to recognize the configuration files (upstream issue); whatever the default configuration it uses works fine but any changes made seems to be ignored by the plugin.
> 
> [alexwforsythe/tmux-which-key#15](https://github.com/alexwforsythe/tmux-which-key/issues/15)

Ah so it turned out a home-manager module is needed in order to make changes via the nix way because the package's python script converts the yaml config file into tmux commands during derivation. See: https://github.com/alexwforsythe/tmux-which-key/issues/15#issuecomment-2581842469

Also I went and renamed it to match the name of the repository.
