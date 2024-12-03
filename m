From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Tue, 03 Dec 2024 12:56:14 +0000
Message-ID: <360215.c2514489343@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#issuecomment-2514489343
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I noticed that currently when doing build or test the profile gets registered, which I don't think is correct. Especially for build.
> > 
> > 
> > Thanks @r-vdp, had to change the patch to make sure that it will only be executed in the non-rollback case but looks good to me.
> 
> Yeah indeed, I also just figured that out.

I also added a test to make sure that we don't break this in future.

Also slipped through a small refactoring. Sorry 😅.
