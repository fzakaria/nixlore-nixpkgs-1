From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.28.0 -> 7.29.0, signal-desktop-beta: 7.29.0-beta.1 -> 7.30.0-beta.1
Date: Fri, 18 Oct 2024 01:16:09 +0000
Message-ID: <349271.c2421027987@nixpkgs.nixlore.dev>
In-Reply-To: <349271@nixpkgs.nixlore.dev>
References: <349271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349271#issuecomment-2421027987
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349271-to-release-24.05 origin/release-24.05
cd .worktree/backport-349271-to-release-24.05
git switch --create backport-349271-to-release-24.05
git cherry-pick -x 25c4c17206af0b03da60e0652489f40d5caa9838 2287e63efddd08de4c0fa7c44a75768344286f0e cdae25b080b3abcf41c85441d304fe853ea4c336
```
