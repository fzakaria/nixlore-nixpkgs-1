From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.7 -> 3.2.8
Date: Fri, 16 Aug 2024 18:39:02 +0000
Message-ID: <333936.c2293981003@nixpkgs.nixlore.dev>
In-Reply-To: <333936@nixpkgs.nixlore.dev>
References: <333936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333936#issuecomment-2293981003
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-333936-to-release-24.05 origin/release-24.05
cd .worktree/backport-333936-to-release-24.05
git switch --create backport-333936-to-release-24.05
git cherry-pick -x ad2474a1f44e3cecdb3b6480d2342958fa0ee928
```
