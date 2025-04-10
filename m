From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.11.6-unstable-2025-02-04 -> 0.11.7
Date: Thu, 10 Apr 2025 06:17:25 +0000
Message-ID: <396912.c2791669317@nixpkgs.nixlore.dev>
In-Reply-To: <396912@nixpkgs.nixlore.dev>
References: <396912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396912#issuecomment-2791669317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396912-to-release-24.11 origin/release-24.11
cd .worktree/backport-396912-to-release-24.11
git switch --create backport-396912-to-release-24.11
git cherry-pick -x 2f19936d3e8a5f8c27a7764289001029f3e2db0e
```
