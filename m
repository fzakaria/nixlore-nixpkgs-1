From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Kernel updates for 2023-10-25
Date: Wed, 25 Oct 2023 11:48:04 +0000
Message-ID: <263317.c1779091309@nixpkgs.nixlore.dev>
In-Reply-To: <263317@nixpkgs.nixlore.dev>
References: <263317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263317#issuecomment-1779091309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-263317-to-release-23.05 origin/release-23.05
cd .worktree/backport-263317-to-release-23.05
git checkout -b backport-263317-to-release-23.05
ancref=$(git merge-base 3be4a51a23edfa3a3c4ceabe25328520dd1d9fd4 2cec7cbd2b9fed81af54c8d633e488fcf1ce9dac)
git cherry-pick -x $ancref..2cec7cbd2b9fed81af54c8d633e488fcf1ce9dac
```
