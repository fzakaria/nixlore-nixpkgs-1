From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision-unwrapped: 0-unstable-2024-09-06 -> 0-unstable-2024-09-09
Date: Tue, 10 Sep 2024 21:01:10 +0000
Message-ID: <340737.c2342003085@nixpkgs.nixlore.dev>
In-Reply-To: <340737@nixpkgs.nixlore.dev>
References: <340737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340737#issuecomment-2342003085
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340737-to-release-24.05 origin/release-24.05
cd .worktree/backport-340737-to-release-24.05
git switch --create backport-340737-to-release-24.05
git cherry-pick -x 249b7bd0a069184f56eee6ac9aa1e6c7ca466c7b
```
