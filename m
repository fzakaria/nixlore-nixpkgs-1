From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.13.1 -> 22.14.0
Date: Tue, 11 Feb 2025 12:49:34 +0000
Message-ID: <381127.c2650728432@nixpkgs.nixlore.dev>
In-Reply-To: <381127@nixpkgs.nixlore.dev>
References: <381127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381127#issuecomment-2650728432
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-381127-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-381127-to-staging-24.11
git switch --create backport-381127-to-staging-24.11
git cherry-pick -x 757d2836919966eef06ed5c4af0647a6f2c297f4
```
