From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: 2.13.5 -> 2.13.6
Date: Thu, 19 Oct 2023 13:22:14 +0000
Message-ID: <262004.c1770980229@nixpkgs.nixlore.dev>
In-Reply-To: <262004@nixpkgs.nixlore.dev>
References: <262004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262004#issuecomment-1770980229
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262004-to-release-23.05 origin/release-23.05
cd .worktree/backport-262004-to-release-23.05
git checkout -b backport-262004-to-release-23.05
ancref=$(git merge-base 80c1aab725151632ddc2a20caeb914e76dd0673c 18748c3dc1923b930f521d4a72d0514db3ececad)
git cherry-pick -x $ancref..18748c3dc1923b930f521d4a72d0514db3ececad
```
