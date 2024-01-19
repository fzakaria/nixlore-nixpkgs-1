From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 21:01:49 +0000
Message-ID: <280941.c1901110140@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901110140
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the easiest way I know of to do this is to create five new commits, one for each maintainer line, and then do `git rebase -i HEAD~10`, where you move each maintainer line commit as a `fixup` below the commit they belong to. But there might be better ways of doing it.
> 
> I don't think it warrants a new PR though, but it's probably not that big of a deal.

Indeed, even better.
