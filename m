From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20250624 -> 20250627
Date: Sat, 28 Jun 2025 14:46:56 +0000
Message-ID: <420541.c3015372215@nixpkgs.nixlore.dev>
In-Reply-To: <420541@nixpkgs.nixlore.dev>
References: <420541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420541#issuecomment-3015372215
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-420541-to-release-24.11 origin/release-24.11
cd .worktree/backport-420541-to-release-24.11
git switch --create backport-420541-to-release-24.11
git cherry-pick -x 790125f6f53f697910ea1820a3f4c20db886157e
```
