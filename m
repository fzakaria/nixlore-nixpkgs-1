From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phpstan: 2.1.13 -> 2.1.14
Date: Mon, 05 May 2025 03:50:25 +0000
Message-ID: <404260.c2849841619@nixpkgs.nixlore.dev>
In-Reply-To: <404260@nixpkgs.nixlore.dev>
References: <404260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404260#issuecomment-2849841619
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404260-to-release-24.11 origin/release-24.11
cd .worktree/backport-404260-to-release-24.11
git switch --create backport-404260-to-release-24.11
git cherry-pick -x c721c2e2cf76589731772f11c555cc20bfc10754
```
