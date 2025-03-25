From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: 0.22.1 -> 0.23.0
Date: Tue, 25 Mar 2025 07:39:54 +0000
Message-ID: <389253.c2750358353@nixpkgs.nixlore.dev>
In-Reply-To: <389253@nixpkgs.nixlore.dev>
References: <389253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389253#issuecomment-2750358353
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389253-to-release-24.11 origin/release-24.11
cd .worktree/backport-389253-to-release-24.11
git switch --create backport-389253-to-release-24.11
git cherry-pick -x 1949dc49aa61f665d71b9084c9c7bde0b6a889a1
```
