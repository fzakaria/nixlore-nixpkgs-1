From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.27.0 -> 0.28.0
Date: Wed, 23 Apr 2025 14:39:01 +0000
Message-ID: <374202.c2824541679@nixpkgs.nixlore.dev>
In-Reply-To: <374202@nixpkgs.nixlore.dev>
References: <374202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374202#issuecomment-2824541679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-374202-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-374202-to-staging-24.11
git switch --create backport-374202-to-staging-24.11
git cherry-pick -x 7f3e38ca45fd28c829c9c85bcfbd0a63eb3d9b14
```
