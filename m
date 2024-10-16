From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 131.0.2 -> 131.0.3
Date: Wed, 16 Oct 2024 01:30:23 +0000
Message-ID: <348535.c2415543750@nixpkgs.nixlore.dev>
In-Reply-To: <348535@nixpkgs.nixlore.dev>
References: <348535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348535#issuecomment-2415543750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348535-to-release-24.05 origin/release-24.05
cd .worktree/backport-348535-to-release-24.05
git switch --create backport-348535-to-release-24.05
git cherry-pick -x 068040bfa1e3f50841df30037a34a6adb9ed9d60 82f08f303aa4aca50388484ff593a3dfeb06a487
```
