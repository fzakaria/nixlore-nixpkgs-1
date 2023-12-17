From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidcheck: Simplify installation, update, pkg-config
Date: Sun, 17 Dec 2023 08:11:35 +0000
Message-ID: <274297.c1859068701@nixpkgs.nixlore.dev>
In-Reply-To: <274297@nixpkgs.nixlore.dev>
References: <274297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274297#issuecomment-1859068701
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-274297-to-release-23.05 origin/release-23.05
cd .worktree/backport-274297-to-release-23.05
git switch --create backport-274297-to-release-23.05
git cherry-pick -x ab8cf01579ce0eba0202b0c84a71fd54ccfe4fc2 789df4b46d8c43e30999f8d41f52ab9149427b5b a7447f9e338fbaa12aeda5849041a39e04dd4b11
```
