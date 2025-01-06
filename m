From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashes: 1.1.0 -> 1.1.1
Date: Mon, 06 Jan 2025 12:05:50 +0000
Message-ID: <371135.c2572976383@nixpkgs.nixlore.dev>
In-Reply-To: <371135@nixpkgs.nixlore.dev>
References: <371135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371135#issuecomment-2572976383
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371135-to-release-24.11 origin/release-24.11
cd .worktree/backport-371135-to-release-24.11
git switch --create backport-371135-to-release-24.11
git cherry-pick -x b540a80105b5a72be64b8ca58f55a056e7baebe7
```
