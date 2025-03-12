From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.17.0 -> 0.18.2
Date: Wed, 12 Mar 2025 16:08:26 +0000
Message-ID: <389186.c2718397154@nixpkgs.nixlore.dev>
In-Reply-To: <389186@nixpkgs.nixlore.dev>
References: <389186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389186#issuecomment-2718397154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389186-to-release-24.11 origin/release-24.11
cd .worktree/backport-389186-to-release-24.11
git switch --create backport-389186-to-release-24.11
git cherry-pick -x 63fba9c6d6570672b1fbc5db6ab524f50a55a6a4
```
