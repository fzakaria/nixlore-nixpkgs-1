From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2: 3.1.4 -> 3.1.5
Date: Tue, 24 Dec 2024 06:39:07 +0000
Message-ID: <367410.c2560728748@nixpkgs.nixlore.dev>
In-Reply-To: <367410@nixpkgs.nixlore.dev>
References: <367410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367410#issuecomment-2560728748
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-367410-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-367410-to-staging-24.05
git switch --create backport-367410-to-staging-24.05
git cherry-pick -x 143eb2efc7b644bc8db4280da0d6582a6f1cd58f
```
