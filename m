From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Fri, 05 Apr 2024 15:18:26 +0000
Message-ID: <295846.c2040069704@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2040069704
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> says who ? of course they can be documented, just look at the nixpkgs documentation. Not only that but it's a lot easier to test a wrapper than a module.

Right, the only problem is that only few of them are documented because it's not generated automatically.

> Because it can be used outside nixos.

Do you have any idea how to implement it? I thought we have to set YAZI_CONFIG_HOME in the wrapper and this overrides the default config files. So if the plugins are installed with the wrapper then the config also needs to be set with the wrapper. And this module will become a wrapper of the wrapper? Or a generator of the config home directory?
