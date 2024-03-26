From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set OMP_NUM_THREADS=1 by default
Date: Tue, 26 Mar 2024 19:46:16 +0000
Message-ID: <299008.c2021331342@nixpkgs.nixlore.dev>
In-Reply-To: <299008@nixpkgs.nixlore.dev>
References: <299008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299008#issuecomment-2021331342
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-299008-to-release-23.11 origin/release-23.11
cd .worktree/backport-299008-to-release-23.11
git switch --create backport-299008-to-release-23.11
git cherry-pick -x 70fa188e175ab9d1034416374b2af15ad94decbc
```
