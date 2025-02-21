From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2025.02.12.16.51.stable_03 -> 0.2025.02.19.08.02.stable_04
Date: Fri, 21 Feb 2025 19:00:37 +0000
Message-ID: <383998.c2675321679@nixpkgs.nixlore.dev>
In-Reply-To: <383998@nixpkgs.nixlore.dev>
References: <383998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383998#issuecomment-2675321679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383998-to-release-24.11 origin/release-24.11
cd .worktree/backport-383998-to-release-24.11
git switch --create backport-383998-to-release-24.11
git cherry-pick -x 7e5b0e0e65e59c008f34202f97a7dc208ef98cb7
```
