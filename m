From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add missing `meta.mainProgram`
Date: Fri, 12 Apr 2024 00:20:25 +0000
Message-ID: <275596.c2050754742@nixpkgs.nixlore.dev>
In-Reply-To: <275596@nixpkgs.nixlore.dev>
References: <275596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275596#issuecomment-2050754742
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-275596-to-release-23.11 origin/release-23.11
cd .worktree/backport-275596-to-release-23.11
git switch --create backport-275596-to-release-23.11
git cherry-pick -x 7501d682b8ea82d061fc87b9aebf97246725d351
```
