From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: 21.1.8 -> 21.1.9
Date: Fri, 27 Oct 2023 07:52:27 +0000
Message-ID: <263689.c1782463646@nixpkgs.nixlore.dev>
In-Reply-To: <263689@nixpkgs.nixlore.dev>
References: <263689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263689#issuecomment-1782463646
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-263689-to-release-23.05 origin/release-23.05
cd .worktree/backport-263689-to-release-23.05
git checkout -b backport-263689-to-release-23.05
ancref=$(git merge-base 362e479eb7bcf61b7fd0024987a0d92b8a600992 7f6947092bd15e2ed2247d2d2c4e6c3134d5f4f3)
git cherry-pick -x $ancref..7f6947092bd15e2ed2247d2d2c4e6c3134d5f4f3
```
