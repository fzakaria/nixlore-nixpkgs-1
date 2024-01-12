From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 16.6.1 -> 16.7.0
Date: Fri, 12 Jan 2024 12:05:15 +0000
Message-ID: <276861.c1889003900@nixpkgs.nixlore.dev>
In-Reply-To: <276861@nixpkgs.nixlore.dev>
References: <276861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276861#issuecomment-1889003900
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-276861-to-release-23.11 origin/release-23.11
cd .worktree/backport-276861-to-release-23.11
git switch --create backport-276861-to-release-23.11
git cherry-pick -x f77a7e5921a16018f8edeaf37cc4d57d8dde5600
```
