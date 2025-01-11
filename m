From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.16.1-2 -> 1.16.1-3
Date: Sat, 11 Jan 2025 12:39:46 +0000
Message-ID: <371441.c2585249795@nixpkgs.nixlore.dev>
In-Reply-To: <371441@nixpkgs.nixlore.dev>
References: <371441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371441#issuecomment-2585249795
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371441-to-release-24.11 origin/release-24.11
cd .worktree/backport-371441-to-release-24.11
git switch --create backport-371441-to-release-24.11
git cherry-pick -x e57dd5657e23fb03a1d9540d997a2dd1301df252
```
