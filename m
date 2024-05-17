From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver,{ungoogled-,}chromium: 124.0.6367.207 -> 125.0.6422.60
Date: Fri, 17 May 2024 01:09:24 +0000
Message-ID: <312059.c2116451137@nixpkgs.nixlore.dev>
In-Reply-To: <312059@nixpkgs.nixlore.dev>
References: <312059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312059#issuecomment-2116451137
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312059-to-release-23.11 origin/release-23.11
cd .worktree/backport-312059-to-release-23.11
git switch --create backport-312059-to-release-23.11
git cherry-pick -x 01d3f37f6b47f517f044b5101805c1282e475087 55ed4c20f0afdd66d6914865ba7ec03ce3c7ee35 81c988db8af8674c8905f3286f058f0456ecb6b8 3809fdf55c2147613bf123d46e0190c7bf3717c9
```
