From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: 2.1.0 -> 2.2.3
Date: Mon, 06 Jan 2025 12:36:42 +0000
Message-ID: <371028.c2573026986@nixpkgs.nixlore.dev>
In-Reply-To: <371028@nixpkgs.nixlore.dev>
References: <371028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371028#issuecomment-2573026986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371028-to-release-24.11 origin/release-24.11
cd .worktree/backport-371028-to-release-24.11
git switch --create backport-371028-to-release-24.11
git cherry-pick -x 36759ee1de5560862bdbb01ba28c5d2a1db7f3d4
```
