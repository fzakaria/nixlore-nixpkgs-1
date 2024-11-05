From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_xanmod, linux_xanmod_latest: 2024-11-01
Date: Tue, 05 Nov 2024 19:53:11 +0000
Message-ID: <353508.c2458034623@nixpkgs.nixlore.dev>
In-Reply-To: <353508@nixpkgs.nixlore.dev>
References: <353508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353508#issuecomment-2458034623
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-353508-to-release-24.05 origin/release-24.05
cd .worktree/backport-353508-to-release-24.05
git switch --create backport-353508-to-release-24.05
git cherry-pick -x daa7d3d93fb919a1716475a8ca60de999fcc0c95 9907a40a5796e17e65e344510ff9f2bcb9625290 1cb34222f9c425544494ed38408ee6db7c6a990a 8fe9056838242e1e5bdeb5d817e0208b72877cdf
```
