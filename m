From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Tue, 29 Apr 2025 17:37:40 +0000
Message-ID: <401250.c2839698082@nixpkgs.nixlore.dev>
In-Reply-To: <401250@nixpkgs.nixlore.dev>
References: <401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250#issuecomment-2839698082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401250-to-release-24.11 origin/release-24.11
cd .worktree/backport-401250-to-release-24.11
git switch --create backport-401250-to-release-24.11
git cherry-pick -x 3e5422c2e7030dbeea5727094f66554a399fa76a d15765c0e91d1a8c1eb61e82318ae2945d93f5b2
```
