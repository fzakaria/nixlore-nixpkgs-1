From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.drf-yasg: 1.21.9 -> 1.21.10
Date: Wed, 12 Mar 2025 23:29:21 +0000
Message-ID: <389230.c2719345362@nixpkgs.nixlore.dev>
In-Reply-To: <389230@nixpkgs.nixlore.dev>
References: <389230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389230#issuecomment-2719345362
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389230-to-release-24.11 origin/release-24.11
cd .worktree/backport-389230-to-release-24.11
git switch --create backport-389230-to-release-24.11
git cherry-pick -x ed395983254d433fe859ba6ffe463b774ddc7fd7
```
