From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 2.1.1 -> 2.1.2
Date: Tue, 02 Jan 2024 18:58:43 +0000
Message-ID: <278307.c1874421987@nixpkgs.nixlore.dev>
In-Reply-To: <278307@nixpkgs.nixlore.dev>
References: <278307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278307#issuecomment-1874421987
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278307-to-release-23.11 origin/release-23.11
cd .worktree/backport-278307-to-release-23.11
git switch --create backport-278307-to-release-23.11
git cherry-pick -x 5c5ba2333f26997e98dfcb7ad5396653cab042f7
```
