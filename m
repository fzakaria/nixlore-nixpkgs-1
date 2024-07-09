From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: unstable-2023-05-31 -> 0-unstable-2024-06-27
Date: Tue, 09 Jul 2024 14:29:36 +0000
Message-ID: <323506.c2217890162@nixpkgs.nixlore.dev>
In-Reply-To: <323506@nixpkgs.nixlore.dev>
References: <323506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323506#issuecomment-2217890162
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323506-to-release-24.05 origin/release-24.05
cd .worktree/backport-323506-to-release-24.05
git switch --create backport-323506-to-release-24.05
git cherry-pick -x 5be87108880900c85f3ce454ea5ebb40c4fcc1f7
```
