From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.10+k3s1 -> 1.29.11+k3s1
Date: Tue, 17 Dec 2024 19:00:10 +0000
Message-ID: <364689.c2549363462@nixpkgs.nixlore.dev>
In-Reply-To: <364689@nixpkgs.nixlore.dev>
References: <364689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364689#issuecomment-2549363462
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364689-to-release-24.11 origin/release-24.11
cd .worktree/backport-364689-to-release-24.11
git switch --create backport-364689-to-release-24.11
git cherry-pick -x a9e6d7a110d6930ec9d4d88836351ef91cc5d2c8
```
