From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: 0.1.5 -> 0.1.7
Date: Thu, 06 Mar 2025 16:44:03 +0000
Message-ID: <373864.c2704380904@nixpkgs.nixlore.dev>
In-Reply-To: <373864@nixpkgs.nixlore.dev>
References: <373864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373864#issuecomment-2704380904
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373864-to-release-24.11 origin/release-24.11
cd .worktree/backport-373864-to-release-24.11
git switch --create backport-373864-to-release-24.11
git cherry-pick -x a14ef5f53f620cece65d40b2605bfab2bced6796
```
