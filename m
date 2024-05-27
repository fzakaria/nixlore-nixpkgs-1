From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix linking with `lld` 17+
Date: Mon, 27 May 2024 19:03:22 +0000
Message-ID: <309887.c2133945987@nixpkgs.nixlore.dev>
In-Reply-To: <309887@nixpkgs.nixlore.dev>
References: <309887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309887#issuecomment-2133945987
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-309887-to-release-24.05 origin/release-24.05
cd .worktree/backport-309887-to-release-24.05
git switch --create backport-309887-to-release-24.05
git cherry-pick -x 6080bfb6cb054c4fe6df6da3836c7930141be897
```
