From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libogg: build shared library
Date: Sun, 03 Nov 2024 21:13:38 +0000
Message-ID: <349503.c2453578921@nixpkgs.nixlore.dev>
In-Reply-To: <349503@nixpkgs.nixlore.dev>
References: <349503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349503#issuecomment-2453578921
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-349503-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-349503-to-staging-24.05
git switch --create backport-349503-to-staging-24.05
git cherry-pick -x d4bc528d44713970bca18c97ba23c01337885978
```
