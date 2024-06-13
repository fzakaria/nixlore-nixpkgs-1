From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: Gear 24.05 -> 24.05.1
Date: Thu, 13 Jun 2024 14:50:17 +0000
Message-ID: <319566.c2165902583@nixpkgs.nixlore.dev>
In-Reply-To: <319566@nixpkgs.nixlore.dev>
References: <319566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319566#issuecomment-2165902583
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319566-to-release-24.05 origin/release-24.05
cd .worktree/backport-319566-to-release-24.05
git switch --create backport-319566-to-release-24.05
git cherry-pick -x da21712bc7424c4c1bb15649cc6fe6751b8d8e12
```
