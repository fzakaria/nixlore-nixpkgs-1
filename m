From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: apply patch for CVE-2025-43903
Date: Thu, 08 May 2025 20:38:46 +0000
Message-ID: <405040.c2864254303@nixpkgs.nixlore.dev>
In-Reply-To: <405040@nixpkgs.nixlore.dev>
References: <405040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405040#issuecomment-2864254303
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-405040-to-release-24.11 origin/release-24.11
cd .worktree/backport-405040-to-release-24.11
git switch --create backport-405040-to-release-24.11
git cherry-pick -x 375774b61c4dc6f3558ed3b3200eba19c7bf33d6
```
