From: "higherorderfunctor" <higherorderfunctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux-which-key: Doesn't work without "xdg-enable" config set
Date: Sun, 26 Jan 2025 03:06:17 +0000
Message-ID: <376560.c2614189308@nixpkgs.nixlore.dev>
In-Reply-To: <376560@nixpkgs.nixlore.dev>
References: <376560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376560#issuecomment-2614189308
X-GitHub-Login: higherorderfunctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NovaViper might be worth patching the source in nixpkgs so the default config works out of the box.  Enabling XDG as the default should load the example config.  Probably a simple enough substitute in place call.

If you have any issues getting a home manager module together let me know.  I don't have time to be a maintainer but I can assist with unblocking you if you get stuck.

@Herschenglime if you follow that issue to my PR to add a flake, there are elements there to reconfigure the plugin in the interim via yaml or nix.  Could also just use the flake in the PR... There is an updated README, just point to my fork for your input.

The yaml config needs to be converted to tmux to work via a python script which is the issue.  The tmux version is hard to read and hand edit.  Ideal for a home manager module to manage those settings.

If you need help let me know until something better is in place.
