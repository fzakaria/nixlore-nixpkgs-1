From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-09-13
Date: Wed, 18 Sep 2024 22:03:58 +0000
Message-ID: <342029.c2359483967@nixpkgs.nixlore.dev>
In-Reply-To: <342029@nixpkgs.nixlore.dev>
References: <342029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342029#issuecomment-2359483967
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342029-to-release-24.05 origin/release-24.05
cd .worktree/backport-342029-to-release-24.05
git switch --create backport-342029-to-release-24.05
git cherry-pick -x cf71c1dfcdee7ef0fa9f150cc556e6d4e3f1f3fa 14dec03c8760e74f220b5f1a4fcc88b64a7e63ae
```
