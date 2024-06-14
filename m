From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: enable xdg.portal by default + use lib.mkDefault for enableWlrPortal
Date: Fri, 14 Jun 2024 10:42:20 +0000
Message-ID: <318759.c2167754788@nixpkgs.nixlore.dev>
In-Reply-To: <318759@nixpkgs.nixlore.dev>
References: <318759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318759#issuecomment-2167754788
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318759-to-release-24.05 origin/release-24.05
cd .worktree/backport-318759-to-release-24.05
git switch --create backport-318759-to-release-24.05
git cherry-pick -x 9585e5d3aa0ad34b9e6a3bc2b3a1b4ca13befc85 5b216845b6976077cf6b117107c9366bef561345
```
