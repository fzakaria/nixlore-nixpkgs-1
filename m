From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-escpr2: 1.2.26 -> 1.2.27
Date: Tue, 11 Mar 2025 17:59:38 +0000
Message-ID: <388506.c2715237179@nixpkgs.nixlore.dev>
In-Reply-To: <388506@nixpkgs.nixlore.dev>
References: <388506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388506#issuecomment-2715237179
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388506-to-release-24.11 origin/release-24.11
cd .worktree/backport-388506-to-release-24.11
git switch --create backport-388506-to-release-24.11
git cherry-pick -x dde29dacd272d39e95851540e7ab12e61eeb46e9 d2890197537e5fd32308b0c3a29a2d4d6c6ff4be
```
