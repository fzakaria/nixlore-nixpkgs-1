From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: 3.2.0 -> 3.2.1
Date: Thu, 20 Feb 2025 15:03:14 +0000
Message-ID: <382984.c2671766755@nixpkgs.nixlore.dev>
In-Reply-To: <382984@nixpkgs.nixlore.dev>
References: <382984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382984#issuecomment-2671766755
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382984-to-release-24.11 origin/release-24.11
cd .worktree/backport-382984-to-release-24.11
git switch --create backport-382984-to-release-24.11
git cherry-pick -x 35db52e2af1aca1a5e0b642c92056657d8d21abd
```
