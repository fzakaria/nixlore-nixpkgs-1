From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix out-of-tree module builds on Linux 6.13
Date: Fri, 24 Jan 2025 23:05:37 +0000
Message-ID: <376078.c2613563418@nixpkgs.nixlore.dev>
In-Reply-To: <376078@nixpkgs.nixlore.dev>
References: <376078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376078#issuecomment-2613563418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376078-to-release-24.11 origin/release-24.11
cd .worktree/backport-376078-to-release-24.11
git switch --create backport-376078-to-release-24.11
git cherry-pick -x c805021f3a95da44a1811f1235b997f57d893dc3 aa3e94fe7c5f708f21608efb8b5821db67a27ddc
```
