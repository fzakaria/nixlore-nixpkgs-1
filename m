From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.2.69 -> 0.2.71
Date: Tue, 18 Jun 2024 13:01:14 +0000
Message-ID: <320705.c2176047653@nixpkgs.nixlore.dev>
In-Reply-To: <320705@nixpkgs.nixlore.dev>
References: <320705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320705#issuecomment-2176047653
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-320705-to-release-24.05 origin/release-24.05
cd .worktree/backport-320705-to-release-24.05
git switch --create backport-320705-to-release-24.05
git cherry-pick -x 3022e36db0d0a5c0e1e1debdda2ce1336473f1c7 fc0b2f8051b7c9ba161f2a003ce7ee39f8e8c969
```
