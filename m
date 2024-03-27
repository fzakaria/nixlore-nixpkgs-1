From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 27 Mar 2024 13:59:10 +0000
Message-ID: <291897.c2022844897@nixpkgs.nixlore.dev>
In-Reply-To: <291897@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#issuecomment-2022844897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291897-to-release-23.11 origin/release-23.11
cd .worktree/backport-291897-to-release-23.11
git switch --create backport-291897-to-release-23.11
git cherry-pick -x 5ba311a026ad3e6f3ad210e82428d222fdb4eca8 306fe56f63d8b14e7e50a5abc4a527032f2538b2
```
