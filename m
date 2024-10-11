From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legcord: init at 1.0.0, armcord: remove, add throw with migration details
Date: Fri, 11 Oct 2024 22:13:58 +0000
Message-ID: <347971.c2408184943@nixpkgs.nixlore.dev>
In-Reply-To: <347971@nixpkgs.nixlore.dev>
References: <347971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347971#issuecomment-2408184943
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347971-to-release-24.05 origin/release-24.05
cd .worktree/backport-347971-to-release-24.05
git switch --create backport-347971-to-release-24.05
git cherry-pick -x b09274abf6c7a65789c06935eefa1915ddb21413 cda7f752c25492322eb38c54dddb38fa381b9d85
```
