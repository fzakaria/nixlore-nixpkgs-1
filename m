From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.31.3 -> 1.32.0
Date: Fri, 11 Dec 2026 17:31:30 +0000
Message-ID: <564171.c7628999795@nixpkgs.nixlore.dev>
In-Reply-To: <564171@nixpkgs.nixlore.dev>
References: <564171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564171#issuecomment-7628999795
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564171-to-release-26.05 origin/release-26.05
cd .worktree/backport-564171-to-release-26.05
git switch --create backport-564171-to-release-26.05
git cherry-pick -x f08550e199fc735717bd4732d1c175447570d0f2
```
