From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden: 2023.9.0 -> 2023.9.3
Date: Mon, 23 Oct 2023 19:48:03 +0000
Message-ID: <262797.c1775912927@nixpkgs.nixlore.dev>
In-Reply-To: <262797@nixpkgs.nixlore.dev>
References: <262797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262797#issuecomment-1775912927
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262797-to-release-23.05 origin/release-23.05
cd .worktree/backport-262797-to-release-23.05
git checkout -b backport-262797-to-release-23.05
ancref=$(git merge-base 40f43be98117c4fe54a4e0fcf9b1a79aafe3d822 33981053289592b9fccc1c491dd385d47be26b90)
git cherry-pick -x $ancref..33981053289592b9fccc1c491dd385d47be26b90
```
