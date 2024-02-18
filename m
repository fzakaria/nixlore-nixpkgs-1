From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptunnel: init at 0.72
Date: Sun, 18 Feb 2024 20:39:43 +0000
Message-ID: <289636.c1951439176@nixpkgs.nixlore.dev>
In-Reply-To: <289636@nixpkgs.nixlore.dev>
References: <289636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289636#issuecomment-1951439176
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @a-n-n-a-l-e-e should we add also the other patch files from Salsa Debian?
> > > 
> > > 
> > > i'd only add the memset patch. the others don't really matter.
> > 
> > 
> > Ah... I added also the other ones... Is it a problem?
> 
> you should remove the add_hardening_flags.diff and makefile-debian-prefix.patch because they are not doing anything. the others are at least fixing typos.

Fixed.
