From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Sat, 20 Jan 2024 15:58:57 +0000
Message-ID: <264552.c1902151923@nixpkgs.nixlore.dev>
In-Reply-To: <264552@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#issuecomment-1902151923
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-264552-to-release-23.11 origin/release-23.11
cd .worktree/backport-264552-to-release-23.11
git switch --create backport-264552-to-release-23.11
git cherry-pick -x 13203a72164794dd7ee7541952a8d6228076f09a 58cbe00eb63f9e590965c2b05ef84b2b046e5eea 07d610c8ab3104c5e13d605e475ab7d1b28c08ff
```
