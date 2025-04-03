From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago-minecraft: 0.5.1 -> 0.6.0
Date: Thu, 03 Apr 2025 15:33:03 +0000
Message-ID: <395198.c2776199817@nixpkgs.nixlore.dev>
In-Reply-To: <395198@nixpkgs.nixlore.dev>
References: <395198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395198#issuecomment-2776199817
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395198-to-release-24.11 origin/release-24.11
cd .worktree/backport-395198-to-release-24.11
git switch --create backport-395198-to-release-24.11
git cherry-pick -x 3c80982ec9501e8f5b3ea7d33829a4e459272b2f
```
