From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: fix css issue with patch file
Date: Wed, 10 Jul 2024 00:14:27 +0000
Message-ID: <324697.c2219110750@nixpkgs.nixlore.dev>
In-Reply-To: <324697@nixpkgs.nixlore.dev>
References: <324697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324697#issuecomment-2219110750
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like refreshing the branch on my fork was not a good idea, it pulled all changes from master, while there are no conflicts not sure if that would be a good idea.

What do you mean by "refreshing"? Just pulling your fix-bruno-tabs branch shouldn't create extra merge commits.

> So I am thinking to start over and create a new branch to make the changes (and remember to not make any refresh of the branch with master), does that sound like a better plan? I just don't want to cause any issues with that might be some mistakes from my limited experience with git.

Yes, creating a new branch, recreating the changes and opening a new PR can work. Make sure to create the branch from master (or nixos-unstable to avoid potential mass rebuilds).

I think `git checkout fix-bruno-tabs` and `git reset --hard d6c9297e46493e307005ff313c63528994c32cdf` would fix your issue, but as a novice git user I'd go with starting from scratch too.
