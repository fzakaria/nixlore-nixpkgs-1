From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sat, 27 Jan 2024 00:36:50 +0000
Message-ID: <284135.c1912871945@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1912871945
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @JulienMalka in #283547 I proposed to use the `sort-key` to allow to reliably sort non-NixOS entries after NixOS ones, to avoid situations where a headless server boots into memtest86 for instance. It seems that the default entry is not always correctly selected otherwise and the first entry ends up being selected.
> > 
> > Do you see a way to support that in combination with this PR?
> 
> I'd advise supporting `sort key` for `memtest86` and `netbootxyz` maybe? 

Yeah that's what I did in that PR indeed. You mean that you wouldn't make the one for NixOS entries configurable?

I think that would be ok if the NixOS entries have a sort key somewhere in the middle of the alphabet so that people can easily sort other entries either before or after.
