From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 7.34.0 -> 7.35.0; signal-desktop(darwin): 7.34.0 -> 7.35.0
Date: Fri, 06 Dec 2024 18:47:43 +0000
Message-ID: <361881.c2523945540@nixpkgs.nixlore.dev>
In-Reply-To: <361881@nixpkgs.nixlore.dev>
References: <361881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361881#issuecomment-2523945540
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-361881-to-release-24.05 origin/release-24.05
cd .worktree/backport-361881-to-release-24.05
git switch --create backport-361881-to-release-24.05
git cherry-pick -x 88f9f6f54e6788004a12bb7d2905d4fd1d880584
```
