From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit: 3.10.0 -> 3.10.1
Date: Sat, 10 Aug 2024 11:55:42 +0000
Message-ID: <333650.c2281299242@nixpkgs.nixlore.dev>
In-Reply-To: <333650@nixpkgs.nixlore.dev>
References: <333650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333650#issuecomment-2281299242
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-333650-to-release-24.05 origin/release-24.05
cd .worktree/backport-333650-to-release-24.05
git switch --create backport-333650-to-release-24.05
git cherry-pick -x 5282d303b4a6b77469870fbd57b3700c28988cd2
```
