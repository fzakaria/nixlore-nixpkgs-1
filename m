From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: mark as insecure
Date: Sat, 26 Apr 2025 12:20:20 +0000
Message-ID: <401990.c2832096074@nixpkgs.nixlore.dev>
In-Reply-To: <401990@nixpkgs.nixlore.dev>
References: <401990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401990#issuecomment-2832096074
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401990-to-release-24.11 origin/release-24.11
cd .worktree/backport-401990-to-release-24.11
git switch --create backport-401990-to-release-24.11
git cherry-pick -x 5408a44c6d115aa65866224f6409e7b02b0f5eae
```
