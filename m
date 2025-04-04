From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: 2.2.1 -> 2.2.2
Date: Fri, 04 Apr 2025 21:33:49 +0000
Message-ID: <393369.c2779768124@nixpkgs.nixlore.dev>
In-Reply-To: <393369@nixpkgs.nixlore.dev>
References: <393369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393369#issuecomment-2779768124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393369-to-release-24.11 origin/release-24.11
cd .worktree/backport-393369-to-release-24.11
git switch --create backport-393369-to-release-24.11
git cherry-pick -x f3a10f311dd2914c083f914bc87a5960abae5d95
```
