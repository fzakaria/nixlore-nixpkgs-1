From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-absorb: 0.6.11 -> 0.6.12
Date: Sat, 24 Feb 2024 10:27:30 +0000
Message-ID: <291032.c1962321879@nixpkgs.nixlore.dev>
In-Reply-To: <291032@nixpkgs.nixlore.dev>
References: <291032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291032#issuecomment-1962321879
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291032-to-release-23.11 origin/release-23.11
cd .worktree/backport-291032-to-release-23.11
git switch --create backport-291032-to-release-23.11
git cherry-pick -x 67c17a70367a0c5fcb9fa907a0604a76e841b376
```
