From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: 0-unstable-2024-07-22 -> 0-unstable-2024-09-12
Date: Wed, 18 Sep 2024 22:12:26 +0000
Message-ID: <342283.c2359494562@nixpkgs.nixlore.dev>
In-Reply-To: <342283@nixpkgs.nixlore.dev>
References: <342283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342283#issuecomment-2359494562
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342283-to-release-24.05 origin/release-24.05
cd .worktree/backport-342283-to-release-24.05
git switch --create backport-342283-to-release-24.05
git cherry-pick -x 5805b9622549c1c6cd47e2f72d68a822274b5c37
```
