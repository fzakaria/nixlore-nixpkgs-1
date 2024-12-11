From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubescape: 3.0.21 -> 3.0.22
Date: Wed, 11 Dec 2024 19:43:59 +0000
Message-ID: <364227.c2536963498@nixpkgs.nixlore.dev>
In-Reply-To: <364227@nixpkgs.nixlore.dev>
References: <364227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364227#issuecomment-2536963498
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364227-to-release-24.11 origin/release-24.11
cd .worktree/backport-364227-to-release-24.11
git switch --create backport-364227-to-release-24.11
git cherry-pick -x 045065efb879b73d21458764ee8d738afe40e3e9
```
