From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.10.08.08.02.stable_01 -> 0.2024.10.08.08.02.stable_02
Date: Wed, 16 Oct 2024 12:10:22 +0000
Message-ID: <348065.c2416638204@nixpkgs.nixlore.dev>
In-Reply-To: <348065@nixpkgs.nixlore.dev>
References: <348065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348065#issuecomment-2416638204
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348065-to-release-24.05 origin/release-24.05
cd .worktree/backport-348065-to-release-24.05
git switch --create backport-348065-to-release-24.05
git cherry-pick -x 37534250c50e1d5b547ed05848e97a5995e62c13
```
