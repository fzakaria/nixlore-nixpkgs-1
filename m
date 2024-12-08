From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.waitress: 3.0.0 -> 3.0.2
Date: Sun, 08 Dec 2024 10:10:31 +0000
Message-ID: <353141.c2525573466@nixpkgs.nixlore.dev>
In-Reply-To: <353141@nixpkgs.nixlore.dev>
References: <353141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353141#issuecomment-2525573466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-353141-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-353141-to-staging-24.05
git switch --create backport-353141-to-staging-24.05
git cherry-pick -x 52fa1933c05e373a38b2f3271c3d4890a9138e14 6f1355e00be64f6d829dcf7c1caaab6c3c7f80ff f9fe2e76f40b90587d1bbe990f0755809e742d2a
```
