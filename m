From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envision-unwrapped: 0-unstable-2024-07-03 -> 0-unstable-2024-09-06
Date: Sat, 07 Sep 2024 18:57:57 +0000
Message-ID: <340267.c2336406312@nixpkgs.nixlore.dev>
In-Reply-To: <340267@nixpkgs.nixlore.dev>
References: <340267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340267#issuecomment-2336406312
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340267-to-release-24.05 origin/release-24.05
cd .worktree/backport-340267-to-release-24.05
git switch --create backport-340267-to-release-24.05
git cherry-pick -x 597b2976e7917ce79d43932157aaf9e62c140924 764f7c1011f1fc6a26b1831bc7b7612562cd53a5
```
