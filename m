From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-semver-checks: 0.28.0 -> 0.29.0
Date: Tue, 20 Feb 2024 06:50:44 +0000
Message-ID: <289819.c1953584582@nixpkgs.nixlore.dev>
In-Reply-To: <289819@nixpkgs.nixlore.dev>
References: <289819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289819#issuecomment-1953584582
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289819-to-release-23.11 origin/release-23.11
cd .worktree/backport-289819-to-release-23.11
git switch --create backport-289819-to-release-23.11
git cherry-pick -x 043b7d3ad7735c60ffc151a515f34322e0ca1ef2
```
