From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brogue-ce: 1.14 -> 1.14.1
Date: Sun, 01 Sep 2024 09:42:28 +0000
Message-ID: <338701.c2323258778@nixpkgs.nixlore.dev>
In-Reply-To: <338701@nixpkgs.nixlore.dev>
References: <338701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338701#issuecomment-2323258778
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-338701-to-release-24.05 origin/release-24.05
cd .worktree/backport-338701-to-release-24.05
git switch --create backport-338701-to-release-24.05
git cherry-pick -x a2c345850e5e1d96c62e7fa8ca6c9d77ebad1c37
```
