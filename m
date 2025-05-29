From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: drop
Date: Thu, 29 May 2025 10:25:04 +0000
Message-ID: <412025.c2918969385@nixpkgs.nixlore.dev>
In-Reply-To: <412025@nixpkgs.nixlore.dev>
References: <412025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412025#issuecomment-2918969385
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-412025-to-release-25.05 origin/release-25.05
cd .worktree/backport-412025-to-release-25.05
git switch --create backport-412025-to-release-25.05
git cherry-pick -x c68cec88010e9081baaa9ccdede291c3e1b7558b
```
