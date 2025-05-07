From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.14.0 -> 22.15.0
Date: Wed, 07 May 2025 10:32:25 +0000
Message-ID: <401052.c2858047650@nixpkgs.nixlore.dev>
In-Reply-To: <401052@nixpkgs.nixlore.dev>
References: <401052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401052#issuecomment-2858047650
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401052-to-release-24.11 origin/release-24.11
cd .worktree/backport-401052-to-release-24.11
git switch --create backport-401052-to-release-24.11
git cherry-pick -x 9407b1dfd1e39bf8229ead302593ab2c9fa08941
```
