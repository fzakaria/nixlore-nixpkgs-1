From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Thu, 08 Feb 2024 12:46:13 +0000
Message-ID: <287043.c1934048149@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-1934048149
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @polygon `boot.initrd.systemd.enable = true;` will enable the systemd-based initrd, which _does_ work with the `boot.initrd.network` options; in fact, initrd networking with systemd initrd has seemed significantly more reliable.
> 
> No, I need to use scripted networking because that machine needs to be in a specific VLAN which seems impossible without `postCommands`. But now that we seem to get a proper deprecation period, all is well that ends well and there is sufficient time to migrate this to `networkd`.

Have you tried what we suggested? Tagged VLAN support is built-in... Even VXLAN is possible with that.
