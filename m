From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Wed, 27 Dec 2023 21:40:48 +0000
Message-ID: <276997.c1870644117@nixpkgs.nixlore.dev>
In-Reply-To: <276997@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#issuecomment-1870644117
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @D3vil0p3r, you can add yourself as a maintainer on a new commit for this PR, then `git rebase -i` to move it to before you add the package.
> > 
> > 
> > Which git commands should I run to set myself as maintainer on a new commit for this PR?
> 
> You would make a new commit adding yourself as a maintainer, then `git rebase -i HEAD~5` and move the commit in which you add yourself as maintainer to the first line.

I did. Can you check if the requested changes are right?
