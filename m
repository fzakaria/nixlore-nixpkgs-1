From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision-unwrapped: 0-unstable-2024-09-09 -> 0-unstable-2024-09-21
Date: Sat, 21 Sep 2024 21:01:35 +0000
Message-ID: <343561.c2365318908@nixpkgs.nixlore.dev>
In-Reply-To: <343561@nixpkgs.nixlore.dev>
References: <343561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343561#issuecomment-2365318908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343561-to-release-24.05 origin/release-24.05
cd .worktree/backport-343561-to-release-24.05
git switch --create backport-343561-to-release-24.05
git cherry-pick -x 6c666cd5de2456fd63bea088b50ebd73fccba71e
```
