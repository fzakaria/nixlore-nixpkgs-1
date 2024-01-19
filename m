From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 20:59:57 +0000
Message-ID: <280941.c1901107013@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901107013
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest way I know of to do this is to create five new commits, one for each maintainer line, and then do `git rebase -i HEAD~10`, where you move each maintainer line commit as a `fixup` below the commit they belong to. But there might be better ways of doing it.

I don't think it warrants a new PR though, but it's probably not that big of a deal.
