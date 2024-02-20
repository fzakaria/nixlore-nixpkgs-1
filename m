From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.36 -> 1.0.38
Date: Tue, 20 Feb 2024 14:25:12 +0000
Message-ID: <290176.c1954326815@nixpkgs.nixlore.dev>
In-Reply-To: <290176@nixpkgs.nixlore.dev>
References: <290176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290176#issuecomment-1954326815
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290176-to-release-23.11 origin/release-23.11
cd .worktree/backport-290176-to-release-23.11
git switch --create backport-290176-to-release-23.11
git cherry-pick -x 68ee88392cb3150e3be1c0cbf1303288e2fdaa13
```
