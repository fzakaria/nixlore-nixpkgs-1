From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 0.20.1-unstable-2024-03-08 -> 0.20.1-unstable-2024-03-31
Date: Fri, 05 Apr 2024 20:39:15 +0000
Message-ID: <300643.c2040596710@nixpkgs.nixlore.dev>
In-Reply-To: <300643@nixpkgs.nixlore.dev>
References: <300643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300643#issuecomment-2040596710
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-300643-to-release-23.11 origin/release-23.11
cd .worktree/backport-300643-to-release-23.11
git switch --create backport-300643-to-release-23.11
git cherry-pick -x e79cebc3bfa79f79945b3f831ae1f52bd1e52407
```
