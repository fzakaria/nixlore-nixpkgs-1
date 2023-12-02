From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-irc: fix syscall filter
Date: Sat, 02 Dec 2023 20:44:21 +0000
Message-ID: <271740.c1837249445@nixpkgs.nixlore.dev>
In-Reply-To: <271740@nixpkgs.nixlore.dev>
References: <271740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271740#issuecomment-1837249445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271740-to-release-23.11 origin/release-23.11
cd .worktree/backport-271740-to-release-23.11
git switch --create backport-271740-to-release-23.11
git cherry-pick -x dffba14043168d767a12ff86c39464b8503d3d29
```
