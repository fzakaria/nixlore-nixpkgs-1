From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt: unstable-2024-05-28 -> unstable-2024-07-03
Date: Thu, 04 Jul 2024 19:24:30 +0000
Message-ID: <324192.c2209483113@nixpkgs.nixlore.dev>
In-Reply-To: <324192@nixpkgs.nixlore.dev>
References: <324192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324192#issuecomment-2209483113
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-324192-to-release-24.05 origin/release-24.05
cd .worktree/backport-324192-to-release-24.05
git switch --create backport-324192-to-release-24.05
git cherry-pick -x 72ae7e0c8aa68a24c6002d40bc450ae5d3e6534b
```
