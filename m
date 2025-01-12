From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 133.0.3-1 -> 134.0-1
Date: Sun, 12 Jan 2025 19:12:18 +0000
Message-ID: <372505.c2585883649@nixpkgs.nixlore.dev>
In-Reply-To: <372505@nixpkgs.nixlore.dev>
References: <372505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372505#issuecomment-2585883649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372505-to-release-24.11 origin/release-24.11
cd .worktree/backport-372505-to-release-24.11
git switch --create backport-372505-to-release-24.11
git cherry-pick -x 82ce0774efcda356a88245462d6597868193f5f4
```
