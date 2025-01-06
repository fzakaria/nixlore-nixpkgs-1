From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.20.1 -> 1.20.2
Date: Mon, 06 Jan 2025 14:06:15 +0000
Message-ID: <371350.c2573182924@nixpkgs.nixlore.dev>
In-Reply-To: <371350@nixpkgs.nixlore.dev>
References: <371350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371350#issuecomment-2573182924
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371350-to-release-24.11 origin/release-24.11
cd .worktree/backport-371350-to-release-24.11
git switch --create backport-371350-to-release-24.11
git cherry-pick -x e0a0949cf5fb641315ab0b37465cba4ce9c21398
```
