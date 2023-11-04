From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: 8.0.34 -> 8.0.35
Date: Sat, 04 Nov 2023 17:47:21 +0000
Message-ID: <264456.c1793506160@nixpkgs.nixlore.dev>
In-Reply-To: <264456@nixpkgs.nixlore.dev>
References: <264456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264456#issuecomment-1793506160
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264456-to-release-23.05 origin/release-23.05
cd .worktree/backport-264456-to-release-23.05
git checkout -b backport-264456-to-release-23.05
ancref=$(git merge-base 3f224f060773157a813ba81472d082ce882ec055 390a2965da31baf366685728dd60eca4b6944ee5)
git cherry-pick -x $ancref..390a2965da31baf366685728dd60eca4b6944ee5
```
