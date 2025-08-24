From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.5.2 -> 1.5.4
Date: Sun, 24 Aug 2025 03:51:00 +0000
Message-ID: <420510.c3217730160@nixpkgs.nixlore.dev>
In-Reply-To: <420510@nixpkgs.nixlore.dev>
References: <420510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420510#issuecomment-3217730160
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420510-to-release-25.05 origin/release-25.05
cd .worktree/backport-420510-to-release-25.05
git switch --create backport-420510-to-release-25.05
git cherry-pick -x 2c899485e2fd678dc462694d0158d3cbf2f35b63
```
