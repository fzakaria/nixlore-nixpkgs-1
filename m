From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: 0.237 -> 0.243
Date: Sun, 16 Mar 2025 04:19:51 +0000
Message-ID: <388951.c2727179885@nixpkgs.nixlore.dev>
In-Reply-To: <388951@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951#issuecomment-2727179885
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388951-to-release-24.11 origin/release-24.11
cd .worktree/backport-388951-to-release-24.11
git switch --create backport-388951-to-release-24.11
git cherry-pick -x 9afb1a4753687cd8f46ba1fa45f47ad5e0937062 a1854c77d36583f56b5bae63e6baae3cbf18f8f9
```
