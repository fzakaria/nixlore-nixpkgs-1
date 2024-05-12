From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: 0.2024.04.16.08.02.stable_00 -> 0.2024.05.07.08.02.stable_02
Date: Sun, 12 May 2024 15:54:38 +0000
Message-ID: <308877.c2106298097@nixpkgs.nixlore.dev>
In-Reply-To: <308877@nixpkgs.nixlore.dev>
References: <308877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308877#issuecomment-2106298097
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-308877-to-release-23.11 origin/release-23.11
cd .worktree/backport-308877-to-release-23.11
git switch --create backport-308877-to-release-23.11
git cherry-pick -x d043c404bed3d4f1a0726c3ff43491b82760c63f 7222a513ce690f83f143aacbe1bed4a4726d35f5
```
