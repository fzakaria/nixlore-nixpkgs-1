From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: fix darwin build
Date: Thu, 21 Nov 2024 13:42:27 +0000
Message-ID: <357494.c2491201003@nixpkgs.nixlore.dev>
In-Reply-To: <357494@nixpkgs.nixlore.dev>
References: <357494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357494#issuecomment-2491201003
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357494-to-release-24.05 origin/release-24.05
cd .worktree/backport-357494-to-release-24.05
git switch --create backport-357494-to-release-24.05
git cherry-pick -x 304d33e04d2a3871f4372c3c143d1523220fc5e5
```
