From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Thu, 18 Jul 2024 09:14:33 +0000
Message-ID: <280260.c2236021497@nixpkgs.nixlore.dev>
In-Reply-To: <280260@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#issuecomment-2236021497
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-280260-to-release-24.05 origin/release-24.05
cd .worktree/backport-280260-to-release-24.05
git switch --create backport-280260-to-release-24.05
git cherry-pick -x 8ab84eeae31de441e5f6f7c1a9d64533c16cea8c
```
