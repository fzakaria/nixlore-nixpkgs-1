From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelfUnstable: 0.18.0-unstable-2024-11-18 -> 0.18.0-unstable-2025-01-07
Date: Thu, 10 Apr 2025 18:45:03 +0000
Message-ID: <371776.c2794830636@nixpkgs.nixlore.dev>
In-Reply-To: <371776@nixpkgs.nixlore.dev>
References: <371776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371776#issuecomment-2794830636
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371776-to-release-24.11 origin/release-24.11
cd .worktree/backport-371776-to-release-24.11
git switch --create backport-371776-to-release-24.11
git cherry-pick -x 4b5acb284fdd4e8233c5957a5647179317d17fe2
```
