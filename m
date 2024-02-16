From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preserves-tools: 4.992.2 -> 4.994.0
Date: Fri, 16 Feb 2024 14:11:05 +0000
Message-ID: <289056.c1948454999@nixpkgs.nixlore.dev>
In-Reply-To: <289056@nixpkgs.nixlore.dev>
References: <289056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289056#issuecomment-1948454999
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289056-to-release-23.11 origin/release-23.11
cd .worktree/backport-289056-to-release-23.11
git switch --create backport-289056-to-release-23.11
git cherry-pick -x 742c8c59218de05fd6bd75c1c5573801aef312bf
```
