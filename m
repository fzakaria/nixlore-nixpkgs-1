From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: 0.2.1 -> 0.2.2
Date: Mon, 22 Jan 2024 18:14:32 +0000
Message-ID: <282943.c1904548802@nixpkgs.nixlore.dev>
In-Reply-To: <282943@nixpkgs.nixlore.dev>
References: <282943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282943#issuecomment-1904548802
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282943-to-release-23.11 origin/release-23.11
cd .worktree/backport-282943-to-release-23.11
git switch --create backport-282943-to-release-23.11
git cherry-pick -x 637f9c7a1a98004af91ebd01bea549d6ca237dd9
```
