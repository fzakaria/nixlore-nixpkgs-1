From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-12-15
Date: Mon, 23 Dec 2024 09:19:15 +0000
Message-ID: <365420.c2559276338@nixpkgs.nixlore.dev>
In-Reply-To: <365420@nixpkgs.nixlore.dev>
References: <365420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365420#issuecomment-2559276338
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365420-to-release-24.11 origin/release-24.11
cd .worktree/backport-365420-to-release-24.11
git switch --create backport-365420-to-release-24.11
git cherry-pick -x b6373a59c82fb6d3c645f26254c9cb14d6e14433 8ed2a63e0a0337d61299818ce4f5184825159eb5
```
