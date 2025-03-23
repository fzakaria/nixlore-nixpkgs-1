From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk_2: 2.5.3 -> 2.6
Date: Sun, 23 Mar 2025 11:26:08 +0000
Message-ID: <391081.c2746158359@nixpkgs.nixlore.dev>
In-Reply-To: <391081@nixpkgs.nixlore.dev>
References: <391081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391081#issuecomment-2746158359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391081-to-release-24.11 origin/release-24.11
cd .worktree/backport-391081-to-release-24.11
git switch --create backport-391081-to-release-24.11
git cherry-pick -x 2f8d64ceddcb52215aa3e8b568b0c32b0c11b191
```
