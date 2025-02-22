From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: copy over fixes from electron-source, remove no longer needed version conditionals
Date: Sat, 22 Feb 2025 18:17:17 +0000
Message-ID: <383706.c2676335976@nixpkgs.nixlore.dev>
In-Reply-To: <383706@nixpkgs.nixlore.dev>
References: <383706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383706#issuecomment-2676335976
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383706-to-release-24.11 origin/release-24.11
cd .worktree/backport-383706-to-release-24.11
git switch --create backport-383706-to-release-24.11
git cherry-pick -x 3670ca87be9d68056b23456a621535649d9cc6ab f17378b5064789c524b635ed25988f59dc1cf24c
```
