From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compressFirmwareXz: fix symlink type check
Date: Sun, 28 Jan 2024 11:23:39 +0000
Message-ID: <284487.c1913560944@nixpkgs.nixlore.dev>
In-Reply-To: <284487@nixpkgs.nixlore.dev>
References: <284487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284487#issuecomment-1913560944
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284487-to-release-23.11 origin/release-23.11
cd .worktree/backport-284487-to-release-23.11
git switch --create backport-284487-to-release-23.11
git cherry-pick -x a136def4f7256146b32e3625e53dcdf7464165f9 24bb06069f1b979f3b516ac10c6d43cbac48db34 59fca7cb6786e2633f97645245da32e5263527f1
```
