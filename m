From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: remove ineffective test deselection and use `disabledTestPaths` for remaining test deselection
Date: Sun, 13 Jul 2025 11:34:43 +0000
Message-ID: <424799.c3066991738@nixpkgs.nixlore.dev>
In-Reply-To: <424799@nixpkgs.nixlore.dev>
References: <424799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424799#issuecomment-3066991738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-424799-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-424799-to-staging-25.05
git switch --create backport-424799-to-staging-25.05
git cherry-pick -x 45b0175c7865e31bb1c1ffa2afc925c3a2acdd89 db1a3f61c4aceaa19564ad5f41b3e350a2001734
```
