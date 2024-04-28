From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Sun, 28 Apr 2024 17:05:51 +0000
Message-ID: <296709.c2081557322@nixpkgs.nixlore.dev>
In-Reply-To: <296709@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#issuecomment-2081557322
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-296709-to-release-23.11 origin/release-23.11
cd .worktree/backport-296709-to-release-23.11
git switch --create backport-296709-to-release-23.11
git cherry-pick -x cbb8cd19a0c004beb7b6ade537a533b32b30d87c 5cf4ffb6b447e8915999a80ba27810114de2c13a
```
