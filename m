From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher 1.1.0 -> 1.1.1
Date: Mon, 02 Dec 2024 15:56:44 +0000
Message-ID: <353151.c2511918482@nixpkgs.nixlore.dev>
In-Reply-To: <353151@nixpkgs.nixlore.dev>
References: <353151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353151#issuecomment-2511918482
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-353151-to-release-24.05 origin/release-24.05
cd .worktree/backport-353151-to-release-24.05
git switch --create backport-353151-to-release-24.05
git cherry-pick -x d4997d0868243c612344b06cb086556e68e543ae
```
