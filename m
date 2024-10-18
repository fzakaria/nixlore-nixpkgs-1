From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mosquitto: cleanup the package code
Date: Fri, 18 Oct 2024 08:04:42 +0000
Message-ID: <349473.c2421767828@nixpkgs.nixlore.dev>
In-Reply-To: <349473@nixpkgs.nixlore.dev>
References: <349473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349473#issuecomment-2421767828
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349473-to-release-24.05 origin/release-24.05
cd .worktree/backport-349473-to-release-24.05
git switch --create backport-349473-to-release-24.05
git cherry-pick -x b48b48ac58e4d58d72af55949459bd62e7fd1b31 90f4a481725fec496232284c2e6c48dc41907c5e 348d9d0414457fb0e0bb7634a15d6ce0a71e0271 0c764c58a46e6ded56e956ae2016b849a2d84aad 9549f7ad3023cb99880fac61966b7ee76430af86
```
