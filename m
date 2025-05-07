From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit: 3.11.2 -> 3.11.3
Date: Wed, 07 May 2025 15:42:58 +0000
Message-ID: <404920.c2859100059@nixpkgs.nixlore.dev>
In-Reply-To: <404920@nixpkgs.nixlore.dev>
References: <404920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404920#issuecomment-2859100059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404920-to-release-24.11 origin/release-24.11
cd .worktree/backport-404920-to-release-24.11
git switch --create backport-404920-to-release-24.11
git cherry-pick -x ebfd190e9f8b5b3252adfd7526bf31030806c997
```
