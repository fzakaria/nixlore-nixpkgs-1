From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.91.2 -> 1.92.1
Date: Sat, 22 Feb 2025 21:43:03 +0000
Message-ID: <383468.c2676414992@nixpkgs.nixlore.dev>
In-Reply-To: <383468@nixpkgs.nixlore.dev>
References: <383468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383468#issuecomment-2676414992
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383468-to-release-24.11 origin/release-24.11
cd .worktree/backport-383468-to-release-24.11
git switch --create backport-383468-to-release-24.11
git cherry-pick -x 639b4629a34b608032f99be18ee558d27595ee7a
```
