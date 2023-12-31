From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: 0.5.39 -> 0.6.0
Date: Sun, 31 Dec 2023 15:45:16 +0000
Message-ID: <277303.c1872979099@nixpkgs.nixlore.dev>
In-Reply-To: <277303@nixpkgs.nixlore.dev>
References: <277303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277303#issuecomment-1872979099
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277303-to-release-23.11 origin/release-23.11
cd .worktree/backport-277303-to-release-23.11
git switch --create backport-277303-to-release-23.11
git cherry-pick -x dfb204b5dd966c9077f583c9327f15fe48d73e1f
```
