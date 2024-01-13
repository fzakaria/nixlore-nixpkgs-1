From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jinja2: 3.1.2 -> 3.1.3
Date: Sat, 13 Jan 2024 17:04:17 +0000
Message-ID: <280144.c1890594169@nixpkgs.nixlore.dev>
In-Reply-To: <280144@nixpkgs.nixlore.dev>
References: <280144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280144#issuecomment-1890594169
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-280144-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-280144-to-staging-23.11
git switch --create backport-280144-to-staging-23.11
git cherry-pick -x 221464d5df7e0f5af986f4b873aed9fa2e886b10 0c56aff1f27dd769f38866ebdcb7b7e0ee002eb3
```
