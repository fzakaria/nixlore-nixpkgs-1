From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmInstallHook: ignore rather than error for missing bin/man keys in package.json
Date: Sun, 24 Dec 2023 21:59:04 +0000
Message-ID: <272495.c1868600210@nixpkgs.nixlore.dev>
In-Reply-To: <272495@nixpkgs.nixlore.dev>
References: <272495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272495#issuecomment-1868600210
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-272495-to-release-23.05 origin/release-23.05
cd .worktree/backport-272495-to-release-23.05
git switch --create backport-272495-to-release-23.05
git cherry-pick -x 816a33f5f0ab68341e8d20a6c88931556c44d316
```
