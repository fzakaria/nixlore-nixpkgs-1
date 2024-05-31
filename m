From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-workspace security updates: 5.27.11.1, 6.0.5.1
Date: Fri, 31 May 2024 16:42:53 +0000
Message-ID: <316200.c2142627709@nixpkgs.nixlore.dev>
In-Reply-To: <316200@nixpkgs.nixlore.dev>
References: <316200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316200#issuecomment-2142627709
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316200-to-release-24.05 origin/release-24.05
cd .worktree/backport-316200-to-release-24.05
git switch --create backport-316200-to-release-24.05
git cherry-pick -x a4e1477b615ac47995219561199269537f02965c fc1689148040bcaf91ffece8c899d0d1aa98044c
```
