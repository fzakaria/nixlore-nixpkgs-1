From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.13.2 -> 0.24.2, move to by-name, adopt
Date: Sat, 17 May 2025 07:16:26 +0000
Message-ID: <405121.c2888169143@nixpkgs.nixlore.dev>
In-Reply-To: <405121@nixpkgs.nixlore.dev>
References: <405121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405121#issuecomment-2888169143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-405121-to-release-25.05 origin/release-25.05
cd .worktree/backport-405121-to-release-25.05
git switch --create backport-405121-to-release-25.05
git cherry-pick -x 29373c41f0bf869ef2ee45337bafb86043d66db2
```
