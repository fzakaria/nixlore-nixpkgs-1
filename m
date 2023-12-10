From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-wenkai: 1.311 -> 1.312
Date: Sun, 10 Dec 2023 21:14:36 +0000
Message-ID: <273339.c1849087059@nixpkgs.nixlore.dev>
In-Reply-To: <273339@nixpkgs.nixlore.dev>
References: <273339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273339#issuecomment-1849087059
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-273339-to-release-23.05 origin/release-23.05
cd .worktree/backport-273339-to-release-23.05
git switch --create backport-273339-to-release-23.05
git cherry-pick -x a2b5fb8e5a935cfde7facebe7ad0b31b3c93f9f2
```
