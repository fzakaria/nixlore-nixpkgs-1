From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-elpi: expose version 2.3.0
Date: Mon, 12 May 2025 15:52:56 +0000
Message-ID: <405053.c2873116169@nixpkgs.nixlore.dev>
In-Reply-To: <405053@nixpkgs.nixlore.dev>
References: <405053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405053#issuecomment-2873116169
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-405053-to-release-24.11 origin/release-24.11
cd .worktree/backport-405053-to-release-24.11
git switch --create backport-405053-to-release-24.11
git cherry-pick -x 64dbe1f70b7fd7c2dfd82a7aee33ba721f0a9157
```
