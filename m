From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 19:29:20 +0000
Message-ID: <391407.c2741469832@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741469832
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have second thoughts about the merge.  Maybe it should have be reviewed by some darwin experts before being merged.  I am slightly for reverting it now.

Before that, I would like to know some facts about "severe performance impacts".  Please answer these questions.

> > The changes merged introduce severe performance impacts when using emacs on battery.
> 
> What is the severe performance impacts? How to reproduce it? If the issue is reproducible, we should revert this PR.
> 
> What channel do you use? I ask this because this PR has not yet reached any [channels](https://status.nixos.org/) at the time of your writing. This makes me wonder if the severe performance impact is caused by this PR.
