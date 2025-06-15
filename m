From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.audible: 1.0.1 -> 1.0.2
Date: Sun, 15 Jun 2025 21:31:38 +0000
Message-ID: <409272.c2974702322@nixpkgs.nixlore.dev>
In-Reply-To: <409272@nixpkgs.nixlore.dev>
References: <409272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409272#issuecomment-2974702322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-409272-to-release-24.11 origin/release-24.11
cd .worktree/backport-409272-to-release-24.11
git switch --create backport-409272-to-release-24.11
git cherry-pick -x 4abce219e7b9f52780ec4e459b6eea0e2c8a2f89
```
