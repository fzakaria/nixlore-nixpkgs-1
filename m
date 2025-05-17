From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.21.0 -> 2.23.0
Date: Sat, 17 May 2025 19:50:07 +0000
Message-ID: <407926.c2888558122@nixpkgs.nixlore.dev>
In-Reply-To: <407926@nixpkgs.nixlore.dev>
References: <407926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407926#issuecomment-2888558122
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407926-to-release-24.11 origin/release-24.11
cd .worktree/backport-407926-to-release-24.11
git switch --create backport-407926-to-release-24.11
git cherry-pick -x 3a1ff730b016dbee321d422380503602b91c1a19
```
