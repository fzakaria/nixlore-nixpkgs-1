From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tree-diff: disable flaky test / failing on edge case
Date: Sun, 29 Jun 2025 13:58:26 +0000
Message-ID: <419207.c3016724168@nixpkgs.nixlore.dev>
In-Reply-To: <419207@nixpkgs.nixlore.dev>
References: <419207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419207#issuecomment-3016724168
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-419207-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-419207-to-staging-24.11
git switch --create backport-419207-to-staging-24.11
git cherry-pick -x 50b75325305279d26777f6c7790cf9b64c2993d9
```
