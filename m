From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchhg: fix hash assertion; make overridable when sha256 set
Date: Tue, 15 Jul 2025 00:38:30 +0000
Message-ID: <423877.c3071517178@nixpkgs.nixlore.dev>
In-Reply-To: <423877@nixpkgs.nixlore.dev>
References: <423877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423877#issuecomment-3071517178
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423877-to-release-25.05 origin/release-25.05
cd .worktree/backport-423877-to-release-25.05
git switch --create backport-423877-to-release-25.05
git cherry-pick -x 49ec48c3dbd4b8fca343918d87684e8a25d9c1c4
```
