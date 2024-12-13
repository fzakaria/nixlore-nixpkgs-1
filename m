From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: 0.15.22 -> 0.15.23
Date: Fri, 13 Dec 2024 10:13:55 +0000
Message-ID: <364408.c2541085838@nixpkgs.nixlore.dev>
In-Reply-To: <364408@nixpkgs.nixlore.dev>
References: <364408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364408#issuecomment-2541085838
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364408-to-release-24.11 origin/release-24.11
cd .worktree/backport-364408-to-release-24.11
git switch --create backport-364408-to-release-24.11
git cherry-pick -x 1738fc791bda4def89c008710557959d077e3369
```
