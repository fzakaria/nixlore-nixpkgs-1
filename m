From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] percona-server_8_0: 8.0.37-29 -> 8.0.39-30, percona-server: 8.4.0-1 -> 8.4.2-2
Date: Fri, 29 Nov 2024 21:16:50 +0000
Message-ID: <359824.c2508670892@nixpkgs.nixlore.dev>
In-Reply-To: <359824@nixpkgs.nixlore.dev>
References: <359824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359824#issuecomment-2508670892
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359824-to-release-24.05 origin/release-24.05
cd .worktree/backport-359824-to-release-24.05
git switch --create backport-359824-to-release-24.05
git cherry-pick -x 2fbd23ab9ee1412063c3a0ede9dc4638bb9aa900 954f9b947ae2d0e0cd276266124910eb37fa13fe c055f6bc0a7ee3b315cc19ae4f20ed32b99bda2a
```
