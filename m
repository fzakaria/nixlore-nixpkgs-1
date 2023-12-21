From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince.meta.mainProgram: init
Date: Thu, 21 Dec 2023 14:43:29 +0000
Message-ID: <275673.c1866396229@nixpkgs.nixlore.dev>
In-Reply-To: <275673@nixpkgs.nixlore.dev>
References: <275673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275673#issuecomment-1866396229
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-275673-to-release-23.05 origin/release-23.05
cd .worktree/backport-275673-to-release-23.05
git switch --create backport-275673-to-release-23.05
git cherry-pick -x a9b40816b110d1345c772ab228d57122287cc98e
```
