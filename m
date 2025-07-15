From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0-unstable-2025-07-08 -> 0-unstable-2025-07-13
Date: Tue, 15 Jul 2025 16:14:35 +0000
Message-ID: <424865.c3074302403@nixpkgs.nixlore.dev>
In-Reply-To: <424865@nixpkgs.nixlore.dev>
References: <424865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424865#issuecomment-3074302403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424865-to-release-25.05 origin/release-25.05
cd .worktree/backport-424865-to-release-25.05
git switch --create backport-424865-to-release-25.05
git cherry-pick -x 28b7f2ca401674f6293d5d6e6ecf4386de58c668
```
