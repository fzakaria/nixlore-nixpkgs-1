From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: 0.6 -> 0.7
Date: Sat, 21 Sep 2024 14:21:49 +0000
Message-ID: <343177.c2365206569@nixpkgs.nixlore.dev>
In-Reply-To: <343177@nixpkgs.nixlore.dev>
References: <343177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343177#issuecomment-2365206569
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343177-to-release-24.05 origin/release-24.05
cd .worktree/backport-343177-to-release-24.05
git switch --create backport-343177-to-release-24.05
git cherry-pick -x 1c1a3fc9b6c03d2dbb9a12a925f916919c1aa985
```
