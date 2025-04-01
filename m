From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rspamd: 3.11.0 -> 3.11.1
Date: Tue, 01 Apr 2025 06:59:59 +0000
Message-ID: <391135.c2768375118@nixpkgs.nixlore.dev>
In-Reply-To: <391135@nixpkgs.nixlore.dev>
References: <391135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391135#issuecomment-2768375118
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391135-to-release-24.11 origin/release-24.11
cd .worktree/backport-391135-to-release-24.11
git switch --create backport-391135-to-release-24.11
git cherry-pick -x 5bcb173eb1f8fd26851bd8be7cf8aec9ce9c7dd0 00996c9f33e3f7400ee51887e0f0b8dfadf3fa9c
```
