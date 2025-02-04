From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add progressFps option
Date: Tue, 04 Feb 2025 21:07:20 +0000
Message-ID: <378041.c2635078382@nixpkgs.nixlore.dev>
In-Reply-To: <378041@nixpkgs.nixlore.dev>
References: <378041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378041#issuecomment-2635078382
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378041-to-release-24.11 origin/release-24.11
cd .worktree/backport-378041-to-release-24.11
git switch --create backport-378041-to-release-24.11
git cherry-pick -x 54dba7bed8a55b4c352cf311e2c0dfd1ff5bbc79 aca35b7fd69e7236f87046f8cea6c2ed13bad999
```
