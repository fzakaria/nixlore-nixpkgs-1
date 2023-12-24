From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.21.2 -> 1.21.3
Date: Sun, 24 Dec 2023 13:26:54 +0000
Message-ID: <275845.c1868517282@nixpkgs.nixlore.dev>
In-Reply-To: <275845@nixpkgs.nixlore.dev>
References: <275845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275845#issuecomment-1868517282
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-275845-to-release-23.11 origin/release-23.11
cd .worktree/backport-275845-to-release-23.11
git switch --create backport-275845-to-release-23.11
git cherry-pick -x 1833b9656940810b71580d08e933322d9fe3077d
```
