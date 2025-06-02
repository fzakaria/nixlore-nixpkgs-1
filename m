From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 139.0-1 -> 139.0.1-1; add owners
Date: Mon, 02 Jun 2025 14:26:22 +0000
Message-ID: <412343.c2930986033@nixpkgs.nixlore.dev>
In-Reply-To: <412343@nixpkgs.nixlore.dev>
References: <412343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412343#issuecomment-2930986033
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412343-to-release-24.11 origin/release-24.11
cd .worktree/backport-412343-to-release-24.11
git switch --create backport-412343-to-release-24.11
git cherry-pick -x 606afc277267ec9b4b926bec6ca1c8d04fb7c6d2 fa7b5cc939db0aae1cf99bb49cea4f0b43d1c910
```
