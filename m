From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_4: 3.4.2 -> 3.4.3
Date: Tue, 15 Apr 2025 12:54:40 +0000
Message-ID: <398804.c2804959630@nixpkgs.nixlore.dev>
In-Reply-To: <398804@nixpkgs.nixlore.dev>
References: <398804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398804#issuecomment-2804959630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398804-to-release-24.11 origin/release-24.11
cd .worktree/backport-398804-to-release-24.11
git switch --create backport-398804-to-release-24.11
git cherry-pick -x fb4390604f89825e423bd82c9e3d60b2ae1c7e08
```
