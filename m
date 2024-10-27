From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teams-for-linux: 1.11.0 -> 1.11.2
Date: Sun, 27 Oct 2024 14:25:23 +0000
Message-ID: <350497.c2440045079@nixpkgs.nixlore.dev>
In-Reply-To: <350497@nixpkgs.nixlore.dev>
References: <350497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350497#issuecomment-2440045079
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350497-to-release-24.05 origin/release-24.05
cd .worktree/backport-350497-to-release-24.05
git switch --create backport-350497-to-release-24.05
git cherry-pick -x bce77b92c607c68fda5606294317c3625671897e edbaf29b2ae0e34bdc92df725454975c00358094 0cf4af90813d31923d775d5f319c6f24cf8afc1b
```
