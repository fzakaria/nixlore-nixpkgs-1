From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump_syms: 2.3.3 -> 2.3.4
Date: Sun, 22 Sep 2024 19:38:39 +0000
Message-ID: <340110.c2366933492@nixpkgs.nixlore.dev>
In-Reply-To: <340110@nixpkgs.nixlore.dev>
References: <340110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340110#issuecomment-2366933492
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340110-to-release-24.05 origin/release-24.05
cd .worktree/backport-340110-to-release-24.05
git switch --create backport-340110-to-release-24.05
git cherry-pick -x cb36b6c228e2109677d4239e0f779cb18f1b7fc5
```
