From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-24 -> 7.1.1-25
Date: Thu, 04 Jan 2024 10:15:00 +0000
Message-ID: <278247.c1876840273@nixpkgs.nixlore.dev>
In-Reply-To: <278247@nixpkgs.nixlore.dev>
References: <278247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278247#issuecomment-1876840273
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-278247-to-release-23.11 origin/release-23.11
cd .worktree/backport-278247-to-release-23.11
git switch --create backport-278247-to-release-23.11
git cherry-pick -x 662d10fc8ce9f08580e7ad64c2368a9be8090e55
```
