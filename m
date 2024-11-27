From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Outdated {neo}vimPlugins
Date: Wed, 27 Nov 2024 22:13:41 +0000
Message-ID: <359498.c2504884545@nixpkgs.nixlore.dev>
In-Reply-To: <359498@nixpkgs.nixlore.dev>
References: <359498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359498#issuecomment-2504884545
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if you would need an API key for that. See https://github.com/NixOS/nixpkgs/pull/90257 for previous attempts. IIRC, the choice was made to not require the usage of an github token.

The script uses XML API right now, if we switch instead to REST API, we won't need any additional requests to get description and other information for meta. It can be optimized even further -- to do 1 request per plugin by using GraphQL API, but that requires token.

>  One idea I fancy but no one seems interested to maintain is maybe to provide an exhaustive nix-community/vim-plugins overlay (or even in the neovim-nightly repo) and keep in nixpkgs only popular plugins with > X stars (X ~ 10 ?).

You can't get more exhaustive than we are now. Maybe with some automatic system for discovering and adding plugins, like https://github.com/m15a/flake-awesome-neovim-plugins.
![image](https://github.com/user-attachments/assets/c10aaa0e-0497-4d13-be67-f0159418c8a0)
