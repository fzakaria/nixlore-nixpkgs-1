From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.1.3570.60 -> 7.3.3635.4
Date: Sun, 06 Apr 2025 20:09:19 +0000
Message-ID: <394147.c2781628352@nixpkgs.nixlore.dev>
In-Reply-To: <394147@nixpkgs.nixlore.dev>
References: <394147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394147#issuecomment-2781628352
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394147-to-release-24.11 origin/release-24.11
cd .worktree/backport-394147-to-release-24.11
git switch --create backport-394147-to-release-24.11
git cherry-pick -x 4a261c02f03c3382e1b3d2860e616c1cb67766e3
```
