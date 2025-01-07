From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] consul: 1.20.1 -> 1.20.2
Date: Tue, 07 Jan 2025 02:02:14 +0000
Message-ID: <371454.c2574250254@nixpkgs.nixlore.dev>
In-Reply-To: <371454@nixpkgs.nixlore.dev>
References: <371454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371454#issuecomment-2574250254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371454-to-release-24.11 origin/release-24.11
cd .worktree/backport-371454-to-release-24.11
git switch --create backport-371454-to-release-24.11
git cherry-pick -x 8063eabdf88b1f85fb4027e560028a8ff0e8c424
```
