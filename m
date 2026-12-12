From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 7.1.2-36 -> 7.1.2-37
Date: Sat, 12 Dec 2026 01:14:15 +0000
Message-ID: <598650.c7640986822@nixpkgs.nixlore.dev>
In-Reply-To: <598650@nixpkgs.nixlore.dev>
References: <598650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598650#issuecomment-7640986822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-598650-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-598650-to-staging-26.05
git switch --create backport-598650-to-staging-26.05
git cherry-pick -x 3d68e153e65d265394d9a275c9847cefd2dda25a f153b34f7f98eb25042baae82e039d92ff006b6f
```
