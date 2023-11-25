From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.2.5 -> 0.2.6
Date: Sat, 25 Nov 2023 14:28:33 +0000
Message-ID: <269883.c1826346561@nixpkgs.nixlore.dev>
In-Reply-To: <269883@nixpkgs.nixlore.dev>
References: <269883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269883#issuecomment-1826346561
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-269883-to-release-23.11 origin/release-23.11
cd .worktree/backport-269883-to-release-23.11
git switch --create backport-269883-to-release-23.11
git cherry-pick -x 3e96f75e85822d7b643b894eb1d0c4665122f82e
```
