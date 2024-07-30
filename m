From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patroni: 3.3.1 -> 3.3.2
Date: Tue, 30 Jul 2024 22:54:55 +0000
Message-ID: <331020.c2259335434@nixpkgs.nixlore.dev>
In-Reply-To: <331020@nixpkgs.nixlore.dev>
References: <331020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331020#issuecomment-2259335434
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331020-to-release-24.05 origin/release-24.05
cd .worktree/backport-331020-to-release-24.05
git switch --create backport-331020-to-release-24.05
git cherry-pick -x 95199cb794e996c9d0b38a30a34bb2eafc5ae980
```
