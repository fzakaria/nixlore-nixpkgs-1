From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: 0.33.0 -> 0.39.0
Date: Fri, 26 Jul 2024 19:39:29 +0000
Message-ID: <328499.c2253357315@nixpkgs.nixlore.dev>
In-Reply-To: <328499@nixpkgs.nixlore.dev>
References: <328499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328499#issuecomment-2253357315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328499-to-release-24.05 origin/release-24.05
cd .worktree/backport-328499-to-release-24.05
git switch --create backport-328499-to-release-24.05
git cherry-pick -x a5c855f0492013a47890b484ba5078fe6056e1e8
```
