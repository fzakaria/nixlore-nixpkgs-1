From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.3.11.4 -> 0.9.3.11.5
Date: Wed, 12 Mar 2025 11:51:04 +0000
Message-ID: <388230.c2717623776@nixpkgs.nixlore.dev>
In-Reply-To: <388230@nixpkgs.nixlore.dev>
References: <388230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388230#issuecomment-2717623776
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388230-to-release-24.11 origin/release-24.11
cd .worktree/backport-388230-to-release-24.11
git switch --create backport-388230-to-release-24.11
git cherry-pick -x 1cc8303841f6e50f7a979cf4fe1c3a01021e02c5
```
