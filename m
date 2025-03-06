From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.10.6 -> 0.10.7
Date: Thu, 06 Mar 2025 17:49:41 +0000
Message-ID: <387646.c2704549580@nixpkgs.nixlore.dev>
In-Reply-To: <387646@nixpkgs.nixlore.dev>
References: <387646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387646#issuecomment-2704549580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387646-to-release-24.11 origin/release-24.11
cd .worktree/backport-387646-to-release-24.11
git switch --create backport-387646-to-release-24.11
git cherry-pick -x 29a5f3856d4ee283c49488f7edb78d99d8d8ee6c
```
