From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Sun, 16 Feb 2025 18:53:23 +0000
Message-ID: <348447.c2661568651@nixpkgs.nixlore.dev>
In-Reply-To: <348447@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#issuecomment-2661568651
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-348447-to-release-24.11 origin/release-24.11
cd .worktree/backport-348447-to-release-24.11
git switch --create backport-348447-to-release-24.11
git cherry-pick -x 8f31d5335e3ae6c4bbc181aa8cfdd8a0ae7dbdfd
```
