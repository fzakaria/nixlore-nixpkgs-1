From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riffdiff: 3.3.7 -> 3.3.8
Date: Mon, 13 Jan 2025 20:03:29 +0000
Message-ID: <373511.c2588081643@nixpkgs.nixlore.dev>
In-Reply-To: <373511@nixpkgs.nixlore.dev>
References: <373511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373511#issuecomment-2588081643
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373511-to-release-24.11 origin/release-24.11
cd .worktree/backport-373511-to-release-24.11
git switch --create backport-373511-to-release-24.11
git cherry-pick -x 1beac390f98ecc7eb745d6c54f74d80052d3944a
```
