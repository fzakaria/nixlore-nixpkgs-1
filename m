From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 21.0.1 -> 22.0.0
Date: Fri, 21 Jun 2024 18:42:12 +0000
Message-ID: <321327.c2183275171@nixpkgs.nixlore.dev>
In-Reply-To: <321327@nixpkgs.nixlore.dev>
References: <321327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321327#issuecomment-2183275171
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321327-to-release-24.05 origin/release-24.05
cd .worktree/backport-321327-to-release-24.05
git switch --create backport-321327-to-release-24.05
git cherry-pick -x e47dcab3a433b26ce2c72d76dfb8fa696ff9d978
```
