From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.35 -> 2.11.36
Date: Mon, 24 Mar 2025 22:36:42 +0000
Message-ID: <392698.c2749551782@nixpkgs.nixlore.dev>
In-Reply-To: <392698@nixpkgs.nixlore.dev>
References: <392698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392698#issuecomment-2749551782
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392698-to-release-24.11 origin/release-24.11
cd .worktree/backport-392698-to-release-24.11
git switch --create backport-392698-to-release-24.11
git cherry-pick -x 3099fde6c3f7c9a01f8c44756c4db95b356e1c87
```
