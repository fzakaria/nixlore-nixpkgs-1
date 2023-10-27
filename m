From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: bumps october 2023 - bugfix releases
Date: Fri, 27 Oct 2023 10:00:34 +0000
Message-ID: <263652.c1782640705@nixpkgs.nixlore.dev>
In-Reply-To: <263652@nixpkgs.nixlore.dev>
References: <263652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263652#issuecomment-1782640705
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-263652-to-release-23.05 origin/release-23.05
cd .worktree/backport-263652-to-release-23.05
git checkout -b backport-263652-to-release-23.05
ancref=$(git merge-base dd83f9de26ff7c0326468b659ea4729fa5cf6262 5967b71d8db742a439da6e945c706b949374a514)
git cherry-pick -x $ancref..5967b71d8db742a439da6e945c706b949374a514
```
