From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-mutants: 24.4.0 -> 24.5.0
Date: Wed, 15 May 2024 07:54:40 +0000
Message-ID: <311812.c2111824579@nixpkgs.nixlore.dev>
In-Reply-To: <311812@nixpkgs.nixlore.dev>
References: <311812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311812#issuecomment-2111824579
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-311812-to-release-23.11 origin/release-23.11
cd .worktree/backport-311812-to-release-23.11
git switch --create backport-311812-to-release-23.11
git cherry-pick -x 608d6febb95cb72ea085980528aa2756eaab32cf
```
