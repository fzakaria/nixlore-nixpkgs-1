From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: 17.4 -> 17.5
Date: Wed, 07 May 2025 18:48:53 +0000
Message-ID: <405011.c2859878466@nixpkgs.nixlore.dev>
In-Reply-To: <405011@nixpkgs.nixlore.dev>
References: <405011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405011#issuecomment-2859878466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-405011-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-405011-to-staging-24.11
git switch --create backport-405011-to-staging-24.11
git cherry-pick -x dc01def502114dba85a6b8effda1b0b1f5c7c7e5
```
