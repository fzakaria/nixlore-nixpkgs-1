From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: 3.5.0 -> 3.7.0
Date: Tue, 28 Jan 2025 16:46:49 +0000
Message-ID: <376477.c2619538039@nixpkgs.nixlore.dev>
In-Reply-To: <376477@nixpkgs.nixlore.dev>
References: <376477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376477#issuecomment-2619538039
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to apologize! Thanks for making the PR.

> Not sure what you mean about commit reordering… I don't think their order can be reversed

If you rebase the commits, swapping the order (`git rebase -r -i` or `jj rebase -r @- -B @--`), and then force push ([`git push --force-with-lease`](https://git-scm.com/docs/git-push#Documentation/git-push.txt---no-force-with-lease) or `jj git push`) you'll reverse the commit order and replace the commits in the PR.

That said, it's not necessary — I would want to see them lint fixed before the change but that's not in the contributing guidelines.
