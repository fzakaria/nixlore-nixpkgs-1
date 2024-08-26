From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord updates
Date: Mon, 26 Aug 2024 16:43:03 +0000
Message-ID: <336859.c2310627982@nixpkgs.nixlore.dev>
In-Reply-To: <336859@nixpkgs.nixlore.dev>
References: <336859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336859#issuecomment-2310627982
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336859-to-release-24.05 origin/release-24.05
cd .worktree/backport-336859-to-release-24.05
git switch --create backport-336859-to-release-24.05
git cherry-pick -x 9490a5f310f4b4fc83c149b7bbbf9012ce03671e
```
