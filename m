From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PyKMS maintenance: unstable-2021-01-25 -> 0-unstable-2024-07-06
Date: Sun, 05 Jan 2025 17:09:29 +0000
Message-ID: <369724.c2571691798@nixpkgs.nixlore.dev>
In-Reply-To: <369724@nixpkgs.nixlore.dev>
References: <369724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369724#issuecomment-2571691798
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-369724-to-release-24.11 origin/release-24.11
cd .worktree/backport-369724-to-release-24.11
git switch --create backport-369724-to-release-24.11
git cherry-pick -x e162494ac40ce637fd5cdcb87a83038255ed6abc 0826de34a5452a77edb56aadbed7f0574af55009 92242097202b12f1224481f5d71ec6348eb34843
```
