From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.6.1 -> 17.6.2
Date: Wed, 11 Dec 2024 18:53:39 +0000
Message-ID: <364213.c2536862850@nixpkgs.nixlore.dev>
In-Reply-To: <364213@nixpkgs.nixlore.dev>
References: <364213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364213#issuecomment-2536862850
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-364213-to-release-24.05 origin/release-24.05
cd .worktree/backport-364213-to-release-24.05
git switch --create backport-364213-to-release-24.05
git cherry-pick -x 887e7d91ba8e9514f0e68ef95573ca8083df133f
```
