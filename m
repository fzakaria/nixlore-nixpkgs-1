From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop(aarch64-linux): 7.23.0 -> 7.33.0, signal-desktop(darwin): 7.29.0 -> 7.33.0
Date: Wed, 20 Nov 2024 15:09:50 +0000
Message-ID: <357569.c2488837249@nixpkgs.nixlore.dev>
In-Reply-To: <357569@nixpkgs.nixlore.dev>
References: <357569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357569#issuecomment-2488837249
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357569-to-release-24.05 origin/release-24.05
cd .worktree/backport-357569-to-release-24.05
git switch --create backport-357569-to-release-24.05
git cherry-pick -x c48022dee9719505df436c6048d4ff7b959a89a3 0bcdcae905f1ba86fc79729336f8d9c3286a0336
```
