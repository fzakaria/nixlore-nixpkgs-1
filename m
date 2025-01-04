From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tone: 0.2.3 -> 0.2.4
Date: Sat, 04 Jan 2025 12:03:13 +0000
Message-ID: <370252.c2571267955@nixpkgs.nixlore.dev>
In-Reply-To: <370252@nixpkgs.nixlore.dev>
References: <370252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370252#issuecomment-2571267955
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370252-to-release-24.11 origin/release-24.11
cd .worktree/backport-370252-to-release-24.11
git switch --create backport-370252-to-release-24.11
git cherry-pick -x 4789876b3b0eac0b0c7b117292d3bdb3647cefda
```
