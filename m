From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Tue, 03 Dec 2024 12:33:59 +0000
Message-ID: <360215.c2514441959@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#issuecomment-2514441959
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed that currently when doing build or test the profile gets registered, which I don't think is correct. Especially for build.
> 
> Thanks @r-vdp, had to change the patch to make sure that it will only be executed in the non-rollback case but looks good to me.

Yeah indeed, I also just figured that out.
