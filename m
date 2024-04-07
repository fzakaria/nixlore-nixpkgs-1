From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Sun, 07 Apr 2024 06:46:35 +0000
Message-ID: <295846.c2041339226@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2041339226
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aka if you set files in YAZI_CONFIG_HOME = /etc/yazi then yazi will ignore the files in $XDG_CONFIG_HOME/yazi ?

Yazi by default only loads the config files in home.

> The wrapper could (in impure mode, if we ever want that) generate an init.lua file that chain loads the one in $XDG_CONFIG_HOME ?

I don't think that yazi can load a config file in a config file...

OK, I know how to do that now.
