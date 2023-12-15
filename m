From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages.apps: update & init phonetrack
Date: Fri, 15 Dec 2023 17:02:03 +0000
Message-ID: <274433.c1858199806@nixpkgs.nixlore.dev>
In-Reply-To: <274433@nixpkgs.nixlore.dev>
References: <274433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274433#issuecomment-1858199806
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274433-to-release-23.11 origin/release-23.11
cd .worktree/backport-274433-to-release-23.11
git switch --create backport-274433-to-release-23.11
git cherry-pick -x b06aad8b1313b9f69dee05cdc535fab6ff44ae43 6e2493e7f8f8761fe557d0ad911e7db10b8cf44b
```
