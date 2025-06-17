From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.*: update
Date: Tue, 17 Jun 2025 16:14:05 +0000
Message-ID: <417593.c2980986400@nixpkgs.nixlore.dev>
In-Reply-To: <417593@nixpkgs.nixlore.dev>
References: <417593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417593#issuecomment-2980986400
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-417593-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-417593-to-staging-25.05
git switch --create backport-417593-to-staging-25.05
git cherry-pick -x cb4f2749778df37f8e8ee135caf1da75f4cc5483
```
