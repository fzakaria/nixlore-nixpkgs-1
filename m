From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Adds support for `aarch64-linux`
Date: Sat, 16 Dec 2023 10:18:14 +0000
Message-ID: <272432.c1858781971@nixpkgs.nixlore.dev>
In-Reply-To: <272432@nixpkgs.nixlore.dev>
References: <272432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272432#issuecomment-1858781971
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-272432-to-release-23.05 origin/release-23.05
cd .worktree/backport-272432-to-release-23.05
git switch --create backport-272432-to-release-23.05
git cherry-pick -x 60fd4b2aed0f5c6aa90829204fc8ba3e63a0b6c1
```
