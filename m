From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update Discord packages
Date: Sat, 15 Mar 2025 20:13:02 +0000
Message-ID: <390209.c2726979843@nixpkgs.nixlore.dev>
In-Reply-To: <390209@nixpkgs.nixlore.dev>
References: <390209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390209#issuecomment-2726979843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390209-to-release-24.11 origin/release-24.11
cd .worktree/backport-390209-to-release-24.11
git switch --create backport-390209-to-release-24.11
git cherry-pick -x 63aef1cb834e9693284e322e19f352e4b4b03ec3
```
