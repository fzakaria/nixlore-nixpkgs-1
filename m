From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.4.0.2 -> 4.4.0.3
Date: Fri, 07 Feb 2025 09:48:32 +0000
Message-ID: <377494.c2642447475@nixpkgs.nixlore.dev>
In-Reply-To: <377494@nixpkgs.nixlore.dev>
References: <377494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377494#issuecomment-2642447475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377494-to-release-24.11 origin/release-24.11
cd .worktree/backport-377494-to-release-24.11
git switch --create backport-377494-to-release-24.11
git cherry-pick -x 8b402d186a6bb9b2fadd643c47a94b6c9cbb26f4
```
