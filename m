From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.25.0 -> 7.26.0
Date: Sun, 29 Sep 2024 17:46:26 +0000
Message-ID: <345319.c2381441121@nixpkgs.nixlore.dev>
In-Reply-To: <345319@nixpkgs.nixlore.dev>
References: <345319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345319#issuecomment-2381441121
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345319-to-release-24.05 origin/release-24.05
cd .worktree/backport-345319-to-release-24.05
git switch --create backport-345319-to-release-24.05
git cherry-pick -x 43bbc78db704e059ceb533a651cf29300af180f0
```
