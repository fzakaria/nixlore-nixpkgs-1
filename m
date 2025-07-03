From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.3.8 -> 4.3.9
Date: Thu, 03 Jul 2025 09:59:03 +0000
Message-ID: <421881.c3031658447@nixpkgs.nixlore.dev>
In-Reply-To: <421881@nixpkgs.nixlore.dev>
References: <421881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421881#issuecomment-3031658447
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421881-to-release-25.05 origin/release-25.05
cd .worktree/backport-421881-to-release-25.05
git switch --create backport-421881-to-release-25.05
git cherry-pick -x 605cfcce80bf61ff47815aa8a8d3e275c0655312
```
