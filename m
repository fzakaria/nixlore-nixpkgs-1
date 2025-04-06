From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 117.0.5408.93 -> 117.0.5408.197
Date: Sun, 06 Apr 2025 19:49:43 +0000
Message-ID: <393280.c2781610278@nixpkgs.nixlore.dev>
In-Reply-To: <393280@nixpkgs.nixlore.dev>
References: <393280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393280#issuecomment-2781610278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393280-to-release-24.11 origin/release-24.11
cd .worktree/backport-393280-to-release-24.11
git switch --create backport-393280-to-release-24.11
git cherry-pick -x 98012a71ce00958837e8eade45b35a8f8db3075a
```
