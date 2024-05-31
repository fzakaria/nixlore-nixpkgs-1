From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: fix build
Date: Fri, 31 May 2024 06:34:26 +0000
Message-ID: <315924.c2141322127@nixpkgs.nixlore.dev>
In-Reply-To: <315924@nixpkgs.nixlore.dev>
References: <315924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315924#issuecomment-2141322127
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315924-to-release-24.05 origin/release-24.05
cd .worktree/backport-315924-to-release-24.05
git switch --create backport-315924-to-release-24.05
git cherry-pick -x d3197804cd08b7a3bd9eee170272b0336cd111eb
```
