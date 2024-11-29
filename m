From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 9.14.2 -> 9.14.4
Date: Fri, 29 Nov 2024 19:46:02 +0000
Message-ID: <360139.c2508498910@nixpkgs.nixlore.dev>
In-Reply-To: <360139@nixpkgs.nixlore.dev>
References: <360139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360139#issuecomment-2508498910
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360139-to-release-24.11 origin/release-24.11
cd .worktree/backport-360139-to-release-24.11
git switch --create backport-360139-to-release-24.11
git cherry-pick -x ea0adc05b506daf5986908fde1859eda9d84bbfe
```
