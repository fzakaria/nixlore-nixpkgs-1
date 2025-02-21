From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.6
Date: Fri, 21 Feb 2025 13:21:16 +0000
Message-ID: <367347.c2674540666@nixpkgs.nixlore.dev>
In-Reply-To: <367347@nixpkgs.nixlore.dev>
References: <367347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367347#issuecomment-2674540666
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Branch has been updated with latest version of Morgen, 3.6.6
> 
> Please rebase, merge commits aren't allowed! 

Turns out that rebasing was a pretty poor strategy. It added a ton of partial or unresolved commits. Which surprises me, because I would assume nixpkgs commit history shouldn't contain that kind of discrepancies. Do you know why that's the case?

Anyway, I reset to `nixpkgs` master and cherry-picked the commit for Morgen. So it should be up-to-date now.
