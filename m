From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: refactor tests and fix VM CSM support
Date: Fri, 20 Dec 2024 00:55:42 +0000
Message-ID: <365778.c2556039562@nixpkgs.nixlore.dev>
In-Reply-To: <365778@nixpkgs.nixlore.dev>
References: <365778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365778#issuecomment-2556039562
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365778-to-release-24.11 origin/release-24.11
cd .worktree/backport-365778-to-release-24.11
git switch --create backport-365778-to-release-24.11
git cherry-pick -x d7552b8a2d04caa20ac29f68dad391cacb1bbf32 6cd3dd3c64ac3e2ea0b575769e4235e193fec8f2
```
