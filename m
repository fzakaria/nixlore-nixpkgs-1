From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel 6.6
Date: Mon, 30 Oct 2023 17:13:35 +0000
Message-ID: <264313.c1785691467@nixpkgs.nixlore.dev>
In-Reply-To: <264313@nixpkgs.nixlore.dev>
References: <264313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264313#issuecomment-1785691467
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264313-to-release-23.05 origin/release-23.05
cd .worktree/backport-264313-to-release-23.05
git checkout -b backport-264313-to-release-23.05
ancref=$(git merge-base 423b31f1b24ec8d82baec9a5bb969da892010e6d be33098cfffff918ac527888058436ee193b6cd6)
git cherry-pick -x $ancref..be33098cfffff918ac527888058436ee193b6cd6
```
