From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: 0.8.0 -> 0.8.1
Date: Sat, 18 Jan 2025 12:44:27 +0000
Message-ID: <373905.c2599702282@nixpkgs.nixlore.dev>
In-Reply-To: <373905@nixpkgs.nixlore.dev>
References: <373905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373905#issuecomment-2599702282
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373905-to-release-24.11 origin/release-24.11
cd .worktree/backport-373905-to-release-24.11
git switch --create backport-373905-to-release-24.11
git cherry-pick -x 903a0883ca0a4f23609e5fef782ab99ed689b9f0
```
