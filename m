From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 10.8.8 -> 10.8.9
Date: Wed, 03 Apr 2024 08:17:00 +0000
Message-ID: <299611.c2033875484@nixpkgs.nixlore.dev>
In-Reply-To: <299611@nixpkgs.nixlore.dev>
References: <299611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299611#issuecomment-2033875484
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-299611-to-release-23.11 origin/release-23.11
cd .worktree/backport-299611-to-release-23.11
git switch --create backport-299611-to-release-23.11
git cherry-pick -x c3c6f14c742b28658a8f0a0c294959bfbf78f438
```
