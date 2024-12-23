From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] dpdk: 23.11 -> 23.11.3
Date: Mon, 23 Dec 2024 13:06:30 +0000
Message-ID: <366264.c2559676694@nixpkgs.nixlore.dev>
In-Reply-To: <366264@nixpkgs.nixlore.dev>
References: <366264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366264#issuecomment-2559676694
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366264-to-release-24.05 origin/release-24.05
cd .worktree/backport-366264-to-release-24.05
git switch --create backport-366264-to-release-24.05
git cherry-pick -x 1a0f46204e83cdb42b071209282b1b3a1664dde0
```
