From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernel updates for 2024-11-14
Date: Mon, 18 Nov 2024 08:35:44 +0000
Message-ID: <355921.c2482275024@nixpkgs.nixlore.dev>
In-Reply-To: <355921@nixpkgs.nixlore.dev>
References: <355921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355921#issuecomment-2482275024
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355921-to-release-24.05 origin/release-24.05
cd .worktree/backport-355921-to-release-24.05
git switch --create backport-355921-to-release-24.05
git cherry-pick -x fe74556e9fbde3fc0444aca1f669ab1ef7c2da6e 8dbca107eea4eeb3474f6c20f0b8b4aab062e429 ab249bf1fd0231bd5294ecf6fc17d67b02ba3bdc 6e39bab2d3acfc66fef55ac993aa7f477390424e 4ab23ff7a832d773e8a3797db982015d3f340163
```
