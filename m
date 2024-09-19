From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplify neovim plugin addition
Date: Thu, 19 Sep 2024 09:29:32 +0000
Message-ID: <335931.c2360486730@nixpkgs.nixlore.dev>
In-Reply-To: <335931@nixpkgs.nixlore.dev>
References: <335931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335931#issuecomment-2360486730
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've put up an ugly PR #342884 but which works. I dont really like that it becomes a separate updater but for the time being, it might in fact be simpler :s I will try to do some prior refactoring before completing that PR.
> 
> Is that a separate approach to #336137 or in addition to?

From the first glance, #342884 solves problems specifically for Neovim plugins that are packaged as luarocks, while #336137 solves entirely different set of problems with Vim plugins updater (it almost doesn't touch lua updater). Though it is just from the first look, I don't have much time rn to read the code more
