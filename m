From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.119 -> 2.4.120
Date: Fri, 19 Apr 2024 06:24:35 +0000
Message-ID: <281224.c2065843012@nixpkgs.nixlore.dev>
In-Reply-To: <281224@nixpkgs.nixlore.dev>
References: <281224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281224#issuecomment-2065843012
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-281224-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-281224-to-staging-23.11
git switch --create backport-281224-to-staging-23.11
git cherry-pick -x 74385d58d557f4ce8ece3ba1be870ed947e46fe2
```
