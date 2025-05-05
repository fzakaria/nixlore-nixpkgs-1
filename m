From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/keep-sorted: make it fail
Date: Mon, 05 May 2025 19:43:08 +0000
Message-ID: <404450.c2852150854@nixpkgs.nixlore.dev>
In-Reply-To: <404450@nixpkgs.nixlore.dev>
References: <404450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404450#issuecomment-2852150854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404450-to-release-24.11 origin/release-24.11
cd .worktree/backport-404450-to-release-24.11
git switch --create backport-404450-to-release-24.11
git cherry-pick -x 1ad976ab10eb817db5b80b7e72097bb61119ff5f b36d85b7316a5d3b92f918a6e6f234fbed0183f0
```
