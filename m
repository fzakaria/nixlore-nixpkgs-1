From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: `modules.sh` should check JSON output for predictability
Date: Tue, 19 Dec 2023 21:07:02 +0000
Message-ID: <275264.c1863472362@nixpkgs.nixlore.dev>
In-Reply-To: <275264@nixpkgs.nixlore.dev>
References: <275264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275264#issuecomment-1863472362
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-275264-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-275264-to-staging-23.05
git switch --create backport-275264-to-staging-23.05
git cherry-pick -x fa9727cf1e4916d948529946b877eae7f0a61b0d
```
