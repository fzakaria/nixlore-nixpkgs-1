From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 1.8.1 -> 1.8.4
Date: Sat, 23 Mar 2024 22:43:14 +0000
Message-ID: <281782.c2016622028@nixpkgs.nixlore.dev>
In-Reply-To: <281782@nixpkgs.nixlore.dev>
References: <281782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281782#issuecomment-2016622028
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281782-to-release-23.11 origin/release-23.11
cd .worktree/backport-281782-to-release-23.11
git switch --create backport-281782-to-release-23.11
git cherry-pick -x 9056b165398e89dc989c1b900fe160d0eb76b622
```
