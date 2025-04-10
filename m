From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2025.1.861 -> 2025.2.600
Date: Thu, 10 Apr 2025 21:38:23 +0000
Message-ID: <397049.c2795223629@nixpkgs.nixlore.dev>
In-Reply-To: <397049@nixpkgs.nixlore.dev>
References: <397049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397049#issuecomment-2795223629
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397049-to-release-24.11 origin/release-24.11
cd .worktree/backport-397049-to-release-24.11
git switch --create backport-397049-to-release-24.11
git cherry-pick -x 1c10880b330bf7f791dd70bf4cd59c93f402bf45
```
