From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.12.18.08.02.stable_05 -> 0.2025.01.08.08.02.stable_04
Date: Sun, 12 Jan 2025 15:44:56 +0000
Message-ID: <373038.c2585784933@nixpkgs.nixlore.dev>
In-Reply-To: <373038@nixpkgs.nixlore.dev>
References: <373038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373038#issuecomment-2585784933
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373038-to-release-24.11 origin/release-24.11
cd .worktree/backport-373038-to-release-24.11
git switch --create backport-373038-to-release-24.11
git cherry-pick -x c44d09b408e35fe152337cb045d44a64e7a25691
```
