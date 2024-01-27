From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud, nextcloud-notify_push: set platforms to linux
Date: Sat, 27 Jan 2024 09:47:02 +0000
Message-ID: <283970.c1913097945@nixpkgs.nixlore.dev>
In-Reply-To: <283970@nixpkgs.nixlore.dev>
References: <283970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283970#issuecomment-1913097945
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-283970-to-release-23.11 origin/release-23.11
cd .worktree/backport-283970-to-release-23.11
git switch --create backport-283970-to-release-23.11
git cherry-pick -x 92f44f90bd1c6f47fd25cd5a1a7f8a59a72f89fa 0ae5f8f348ed7fb00c8cc4135760b6babf787ba9
```
