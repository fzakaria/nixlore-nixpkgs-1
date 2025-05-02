From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-podcasts: 0.7.2 -> 25.2
Date: Fri, 02 May 2025 04:26:03 +0000
Message-ID: <401618.c2846284331@nixpkgs.nixlore.dev>
In-Reply-To: <401618@nixpkgs.nixlore.dev>
References: <401618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401618#issuecomment-2846284331
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401618-to-release-24.11 origin/release-24.11
cd .worktree/backport-401618-to-release-24.11
git switch --create backport-401618-to-release-24.11
git cherry-pick -x 7a09a5a0b544746257e1ec525fc830acd16588a3 f3dfe940e0abc7f37e475b98274ad5050cd83a22
```
