From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faircamp: unstable-2023-04-10 -> 0.8.0
Date: Sat, 28 Oct 2023 12:05:41 +0000
Message-ID: <263306.c1783791424@nixpkgs.nixlore.dev>
In-Reply-To: <263306@nixpkgs.nixlore.dev>
References: <263306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263306#issuecomment-1783791424
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-263306-to-release-23.05 origin/release-23.05
cd .worktree/backport-263306-to-release-23.05
git checkout -b backport-263306-to-release-23.05
ancref=$(git merge-base 84a877ed306cf1a6b6f501df66c07d08f03808fe 04a87a55995b552e10c622ef359a96a24e9146c3)
git cherry-pick -x $ancref..04a87a55995b552e10c622ef359a96a24e9146c3
```
