From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2023-10-28
Date: Mon, 30 Oct 2023 09:08:41 +0000
Message-ID: <264002.c1784765891@nixpkgs.nixlore.dev>
In-Reply-To: <264002@nixpkgs.nixlore.dev>
References: <264002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264002#issuecomment-1784765891
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264002-to-release-23.05 origin/release-23.05
cd .worktree/backport-264002-to-release-23.05
git checkout -b backport-264002-to-release-23.05
ancref=$(git merge-base d59ba91d5a8687a8872ce4941ef23533fc2aa009 c3bf00cd574e5856a29fae15b1b4eacf1d3e397a)
git cherry-pick -x $ancref..c3bf00cd574e5856a29fae15b1b4eacf1d3e397a
```
