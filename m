From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-hyprland: 1.3.2 -> 1.3.3
Date: Mon, 22 Jul 2024 17:32:55 +0000
Message-ID: <329152.c2243470584@nixpkgs.nixlore.dev>
In-Reply-To: <329152@nixpkgs.nixlore.dev>
References: <329152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329152#issuecomment-2243470584
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329152-to-release-24.05 origin/release-24.05
cd .worktree/backport-329152-to-release-24.05
git switch --create backport-329152-to-release-24.05
git cherry-pick -x 5806503fbc266283561e7702fd60aaa4535454ef daf16944571a9470cac86f1cde3db43961419ebb
```
