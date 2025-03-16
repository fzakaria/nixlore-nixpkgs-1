From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencommit: 3.2.5 -> 3.2.7
Date: Sun, 16 Mar 2025 04:30:26 +0000
Message-ID: <389929.c2727182888@nixpkgs.nixlore.dev>
In-Reply-To: <389929@nixpkgs.nixlore.dev>
References: <389929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389929#issuecomment-2727182888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389929-to-release-24.11 origin/release-24.11
cd .worktree/backport-389929-to-release-24.11
git switch --create backport-389929-to-release-24.11
git cherry-pick -x 4ebc1e8ae6a0a46eeb57f8167fa5caeefcb29d96
```
