From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inv-sig-helper: 0-unstable-2025-01-31 -> 0-unstable-2025-02-07
Date: Sat, 08 Feb 2025 09:43:51 +0000
Message-ID: <380268.c2644751141@nixpkgs.nixlore.dev>
In-Reply-To: <380268@nixpkgs.nixlore.dev>
References: <380268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380268#issuecomment-2644751141
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380268-to-release-24.11 origin/release-24.11
cd .worktree/backport-380268-to-release-24.11
git switch --create backport-380268-to-release-24.11
git cherry-pick -x 8393b3761f3b50661911afa572e80e0e6c996a1f
```
