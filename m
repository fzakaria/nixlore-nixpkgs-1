From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonplus: 0.5.8 -> 0.5.9
Date: Wed, 05 Nov 2025 17:24:28 +0000
Message-ID: <425112.c3492464135@nixpkgs.nixlore.dev>
In-Reply-To: <425112@nixpkgs.nixlore.dev>
References: <425112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425112#issuecomment-3492464135
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425112-to-release-25.05 origin/release-25.05
cd .worktree/backport-425112-to-release-25.05
git switch --create backport-425112-to-release-25.05
git cherry-pick -x 0dd874f69a016f1cb2a86279f477f0fc7652679b 0ac4a7d07e1f5d19631beecae598032bae472104
```
