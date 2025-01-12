From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-browser: 1.74.0-57065 -> 1.77.0-57419
Date: Sun, 12 Jan 2025 15:45:00 +0000
Message-ID: <373031.c2585785010@nixpkgs.nixlore.dev>
In-Reply-To: <373031@nixpkgs.nixlore.dev>
References: <373031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373031#issuecomment-2585785010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373031-to-release-24.11 origin/release-24.11
cd .worktree/backport-373031-to-release-24.11
git switch --create backport-373031-to-release-24.11
git cherry-pick -x 707123574b08ad776f7ea79fc26bfba827cc560a
```
