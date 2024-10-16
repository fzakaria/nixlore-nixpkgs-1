From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Wed, 16 Oct 2024 10:16:13 +0000
Message-ID: <348697.c2416362467@nixpkgs.nixlore.dev>
In-Reply-To: <348697@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#issuecomment-2416362467
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @yuannan in my case it was because of calibre, see #348845
> > After failure, you'll see the dependency chain, e.g.:
> > ```
> > For full logs, run 'nix log /nix/store/0nhmnczybdkh8xbhrdkr8nfrhbm15yvr-python3.12-pyqt6-6.7.0.dev2404081550.drv'.
> > error: 1 dependencies of derivation '/nix/store/nrrm15pwmrh6x70i8vidix949d07awfn-calibre-7.16.0.drv' failed to build
> > error: 1 dependencies of derivation '/nix/store/bq8djgk38vyl8p2p1cw26daqbn2x9rmn-user-environment.drv' failed to build
> > error: 1 dependencies of derivation '/nix/store/gkjz0sr2cixiad2mnp9ml2jzkc1gyl1i-etc.drv' failed to build
> > ```
> 
> Thanks so much, I've disabled the offending package for the time being. 👍

My workaround for `qutebrowser` is, to fall back to the `nixos-24.05` package until the fix is in `nixos-unstable`.
