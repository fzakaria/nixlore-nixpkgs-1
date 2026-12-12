From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg_{4,6,7}: updates
Date: Sat, 12 Dec 2026 16:57:28 +0000
Message-ID: <599486.c7656010368@nixpkgs.nixlore.dev>
In-Reply-To: <599486@nixpkgs.nixlore.dev>
References: <599486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599486#issuecomment-7656010368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-599486-to-release-26.11 origin/release-26.11
cd .worktree/backport-599486-to-release-26.11
git switch --create backport-599486-to-release-26.11
git cherry-pick -x 7099399535624c8d4ac444405f68f25cb15334ed 649208ea386f29ad0dfdc55fbee0257fc3537310 443675c988148f6c6295b912b44babada1c2c20a 56c3c3377cf4bb80cabe9e0c2abd26a047e97910
```
