From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Wed, 20 Dec 2023 17:00:15 +0000
Message-ID: <272169.c1864825997@nixpkgs.nixlore.dev>
In-Reply-To: <272169@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#issuecomment-1864825997
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Why not add a warning or an assert failure for now and remove the whole code in 24.11?
> > 
> > 
> > That would be here [`master`/nixos/modules/system/boot/systemd.nix#L431-L452](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix?rgh-link-date=2023-12-20T16%3A40%3A12Z#L431-L452)
> 
> So is it ready to merge after I rebase?

You would have to add an assertion in that particular place, then it should be good.
