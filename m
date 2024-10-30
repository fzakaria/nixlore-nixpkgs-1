From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: 3.8.2 -> 3.8.5
Date: Wed, 30 Oct 2024 21:57:36 +0000
Message-ID: <352224.c2448504992@nixpkgs.nixlore.dev>
In-Reply-To: <352224@nixpkgs.nixlore.dev>
References: <352224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352224#issuecomment-2448504992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352224-to-release-24.05 origin/release-24.05
cd .worktree/backport-352224-to-release-24.05
git switch --create backport-352224-to-release-24.05
git cherry-pick -x 5c750ede24b2807f1b63e9542b25526c87e70c52
```
