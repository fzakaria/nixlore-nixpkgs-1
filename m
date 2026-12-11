From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mako: 1.4.1 -> 1.4.3 (#569074)
Date: Fri, 11 Dec 2026 23:39:29 +0000
Message-ID: <600030.c7638950886@nixpkgs.nixlore.dev>
In-Reply-To: <600030@nixpkgs.nixlore.dev>
References: <600030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600030#issuecomment-7638950886
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-600030-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-600030-to-staging-26.05
git switch --create backport-600030-to-staging-26.05
git cherry-pick -x b84044a76de646eb7ac496b2cd907ed4aff4cdbe
```
