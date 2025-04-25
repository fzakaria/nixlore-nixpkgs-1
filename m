From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.16-2025.4.1 -> 3.2.17-2025.4.23
Date: Fri, 25 Apr 2025 09:55:12 +0000
Message-ID: <401587.c2829946659@nixpkgs.nixlore.dev>
In-Reply-To: <401587@nixpkgs.nixlore.dev>
References: <401587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401587#issuecomment-2829946659
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401587-to-release-24.11 origin/release-24.11
cd .worktree/backport-401587-to-release-24.11
git switch --create backport-401587-to-release-24.11
git cherry-pick -x 22ed27785fe96d4d21ce4a697c6d3a24dbcae91a
```
