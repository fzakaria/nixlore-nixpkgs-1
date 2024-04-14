From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.11.1 -> 0.13.1
Date: Sun, 14 Apr 2024 06:00:04 +0000
Message-ID: <294537.c2053922016@nixpkgs.nixlore.dev>
In-Reply-To: <294537@nixpkgs.nixlore.dev>
References: <294537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294537#issuecomment-2053922016
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-294537-to-release-23.11 origin/release-23.11
cd .worktree/backport-294537-to-release-23.11
git switch --create backport-294537-to-release-23.11
git cherry-pick -x ec7438fdc338d0c2da275f4e99caa4ebef4136ca
```
