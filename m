From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sushi: use actual upstream url as homepage
Date: Thu, 19 Sep 2024 13:31:59 +0000
Message-ID: <343026.c2360999750@nixpkgs.nixlore.dev>
In-Reply-To: <343026@nixpkgs.nixlore.dev>
References: <343026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343026#issuecomment-2360999750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343026-to-release-24.05 origin/release-24.05
cd .worktree/backport-343026-to-release-24.05
git switch --create backport-343026-to-release-24.05
git cherry-pick -x 9f3c106bf1beeed3b5cffd8530a35e3fb8d63019
```
