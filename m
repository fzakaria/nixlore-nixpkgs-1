From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: fix crash at startup
Date: Mon, 19 Aug 2024 15:05:12 +0000
Message-ID: <335633.c2296803954@nixpkgs.nixlore.dev>
In-Reply-To: <335633@nixpkgs.nixlore.dev>
References: <335633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335633#issuecomment-2296803954
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335633-to-release-24.05 origin/release-24.05
cd .worktree/backport-335633-to-release-24.05
git switch --create backport-335633-to-release-24.05
git cherry-pick -x da69826d745bdad0f2d9fc00830403387c6f3eb7
```
