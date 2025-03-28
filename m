From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update to latest versions
Date: Fri, 28 Mar 2025 12:06:45 +0000
Message-ID: <393941.c2761174923@nixpkgs.nixlore.dev>
In-Reply-To: <393941@nixpkgs.nixlore.dev>
References: <393941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393941#issuecomment-2761174923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393941-to-release-24.11 origin/release-24.11
cd .worktree/backport-393941-to-release-24.11
git switch --create backport-393941-to-release-24.11
git cherry-pick -x a874a55667d2c24bff0d9774fa79fdd336ce508e 88772e4590d9fae94eb0bfcfb6360c41b876bc21 9cb770073d5bd799406764553e1f040cbabac3b2 15cf69dd7d464c4747619980e5ce38f56b1551cc
```
