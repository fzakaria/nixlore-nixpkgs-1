From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.10.2 -> 4.10.3
Date: Sun, 12 Jan 2025 16:46:03 +0000
Message-ID: <371819.c2585830047@nixpkgs.nixlore.dev>
In-Reply-To: <371819@nixpkgs.nixlore.dev>
References: <371819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371819#issuecomment-2585830047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371819-to-release-24.11 origin/release-24.11
cd .worktree/backport-371819-to-release-24.11
git switch --create backport-371819-to-release-24.11
git cherry-pick -x ea2ecb7b18f65bf3c7e7f976d79a84b4ba8472ec
```
