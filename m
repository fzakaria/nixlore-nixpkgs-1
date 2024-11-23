From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add x86_64-darwin support
Date: Sat, 23 Nov 2024 13:47:16 +0000
Message-ID: <357138.c2495485467@nixpkgs.nixlore.dev>
In-Reply-To: <357138@nixpkgs.nixlore.dev>
References: <357138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357138#issuecomment-2495485467
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357138-to-release-24.11 origin/release-24.11
cd .worktree/backport-357138-to-release-24.11
git switch --create backport-357138-to-release-24.11
git cherry-pick -x e70f97033283b7d67b747835da7567f8917d18e3
```
