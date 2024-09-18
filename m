From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202111: remove unreferenced file
Date: Wed, 18 Sep 2024 12:44:08 +0000
Message-ID: <342746.c2358370708@nixpkgs.nixlore.dev>
In-Reply-To: <342746@nixpkgs.nixlore.dev>
References: <342746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342746#issuecomment-2358370708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342746-to-release-24.05 origin/release-24.05
cd .worktree/backport-342746-to-release-24.05
git switch --create backport-342746-to-release-24.05
git cherry-pick -x 9c9e5a0f77498706aea386078cfce1df2af80a87
```
