From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.28.11 -> 3.28.12
Date: Tue, 07 Nov 2023 00:50:42 +0000
Message-ID: <265604.c1797097860@nixpkgs.nixlore.dev>
In-Reply-To: <265604@nixpkgs.nixlore.dev>
References: <265604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265604#issuecomment-1797097860
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-265604-to-release-23.05 origin/release-23.05
cd .worktree/backport-265604-to-release-23.05
git checkout -b backport-265604-to-release-23.05
ancref=$(git merge-base 6e53b4f5de8dc7387a0e62370f3e8c71aee89151 f623bbbf8a6405f3667757d1bf41c43f09e84138)
git cherry-pick -x $ancref..f623bbbf8a6405f3667757d1bf41c43f09e84138
```
