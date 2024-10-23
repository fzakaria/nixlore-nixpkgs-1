From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legcord: 1.0.1 -> 1.0.2
Date: Wed, 23 Oct 2024 09:30:59 +0000
Message-ID: <350121.c2431481204@nixpkgs.nixlore.dev>
In-Reply-To: <350121@nixpkgs.nixlore.dev>
References: <350121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350121#issuecomment-2431481204
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350121-to-release-24.05 origin/release-24.05
cd .worktree/backport-350121-to-release-24.05
git switch --create backport-350121-to-release-24.05
git cherry-pick -x 65d98a731911414a69d52319aca74b2fb2b14d1d 6ade66eec3f373c9c994d8e2d2454f9e13199b82
```
