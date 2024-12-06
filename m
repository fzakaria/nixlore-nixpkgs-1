From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-relay: fix msrest dependency
Date: Fri, 06 Dec 2024 06:21:48 +0000
Message-ID: <362152.c2522234671@nixpkgs.nixlore.dev>
In-Reply-To: <362152@nixpkgs.nixlore.dev>
References: <362152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362152#issuecomment-2522234671
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-362152-to-release-24.05 origin/release-24.05
cd .worktree/backport-362152-to-release-24.05
git switch --create backport-362152-to-release-24.05
git cherry-pick -x 124b22467423cc1aa1f5b41c7e21c0a7785ba646 f63243de45c1eb03fc752c5215715bba901dbedf
```
