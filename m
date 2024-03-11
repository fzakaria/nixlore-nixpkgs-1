From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Mon, 11 Mar 2024 09:49:20 +0000
Message-ID: <278953.c1988006230@nixpkgs.nixlore.dev>
In-Reply-To: <278953@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#issuecomment-1988006230
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278953-to-release-23.11 origin/release-23.11
cd .worktree/backport-278953-to-release-23.11
git switch --create backport-278953-to-release-23.11
git cherry-pick -x 14aefb6fbd9f4a08154faf0a140ea2b191fc937e
```
