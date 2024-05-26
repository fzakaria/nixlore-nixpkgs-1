From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: switch to github source
Date: Sun, 26 May 2024 13:35:15 +0000
Message-ID: <314510.c2132226704@nixpkgs.nixlore.dev>
In-Reply-To: <314510@nixpkgs.nixlore.dev>
References: <314510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314510#issuecomment-2132226704
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314510-to-release-24.05 origin/release-24.05
cd .worktree/backport-314510-to-release-24.05
git switch --create backport-314510-to-release-24.05
git cherry-pick -x 593fa69c26c442d85e03718ad54c112e7a526bf5
```
