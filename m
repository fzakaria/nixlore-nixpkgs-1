From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.15.0 -> 22.15.1
Date: Sun, 18 May 2025 21:16:20 +0000
Message-ID: <407179.c2889215762@nixpkgs.nixlore.dev>
In-Reply-To: <407179@nixpkgs.nixlore.dev>
References: <407179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407179#issuecomment-2889215762
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407179-to-release-24.11 origin/release-24.11
cd .worktree/backport-407179-to-release-24.11
git switch --create backport-407179-to-release-24.11
git cherry-pick -x 915a9a613609ae016dad0b3f8355e00cde29ddab
```
