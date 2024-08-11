From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bend: 0.2.34 -> 0.2.36
Date: Sun, 11 Aug 2024 23:24:20 +0000
Message-ID: <331620.c2282922927@nixpkgs.nixlore.dev>
In-Reply-To: <331620@nixpkgs.nixlore.dev>
References: <331620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331620#issuecomment-2282922927
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331620-to-release-24.05 origin/release-24.05
cd .worktree/backport-331620-to-release-24.05
git switch --create backport-331620-to-release-24.05
git cherry-pick -x 30a5b3b2fb2726f65f26b5ce81c007ea27a05ab5
```
