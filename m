From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: patch curl version checks
Date: Sat, 08 Mar 2025 10:28:23 +0000
Message-ID: <374850.c2708192275@nixpkgs.nixlore.dev>
In-Reply-To: <374850@nixpkgs.nixlore.dev>
References: <374850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374850#issuecomment-2708192275
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374850-to-release-24.11 origin/release-24.11
cd .worktree/backport-374850-to-release-24.11
git switch --create backport-374850-to-release-24.11
git cherry-pick -x 705289bf705f5edb1d1065e1a98227cb401c1983
```
