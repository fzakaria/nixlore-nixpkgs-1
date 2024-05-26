From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud28: 28.0.5 -> 28.0.6, nextcloud29: 29.0.0 -> 29.0.1
Date: Sun, 26 May 2024 07:40:19 +0000
Message-ID: <314096.c2132115093@nixpkgs.nixlore.dev>
In-Reply-To: <314096@nixpkgs.nixlore.dev>
References: <314096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314096#issuecomment-2132115093
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314096-to-release-23.11 origin/release-23.11
cd .worktree/backport-314096-to-release-23.11
git switch --create backport-314096-to-release-23.11
git cherry-pick -x 84c8e8af002131881ec7bf62d13b24a189a9b860 ff64ac2e176d2a71d5b07c1ea88512b73fc38e43 ea23d5ac3d277f8986135aed32feac9fc477fc03 dd7a48b54fc63a165cde8300f232f375f50431dc
```
