From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.5p1 -> 9.6p1
Date: Tue, 19 Dec 2023 12:24:31 +0000
Message-ID: <275249.c1862665126@nixpkgs.nixlore.dev>
In-Reply-To: <275249@nixpkgs.nixlore.dev>
References: <275249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275249#issuecomment-1862665126
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-275249-to-release-23.05 origin/release-23.05
cd .worktree/backport-275249-to-release-23.05
git switch --create backport-275249-to-release-23.05
git cherry-pick -x 7d565226df0b818af851c810ecf46f4dc39dd900
```
