From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: fix `checkPhase` on Darwin
Date: Sun, 01 Dec 2024 10:48:04 +0000
Message-ID: <360001.c2509683429@nixpkgs.nixlore.dev>
In-Reply-To: <360001@nixpkgs.nixlore.dev>
References: <360001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360001#issuecomment-2509683429
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360001-to-release-24.11 origin/release-24.11
cd .worktree/backport-360001-to-release-24.11
git switch --create backport-360001-to-release-24.11
git cherry-pick -x 393d40b4d2a150177bcc8987b2d3c5bedc292473
```
