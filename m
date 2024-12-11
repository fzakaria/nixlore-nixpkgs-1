From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ebusd: fix device access
Date: Wed, 11 Dec 2024 10:18:29 +0000
Message-ID: <352743.c2535435709@nixpkgs.nixlore.dev>
In-Reply-To: <352743@nixpkgs.nixlore.dev>
References: <352743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352743#issuecomment-2535435709
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-352743-to-release-24.11 origin/release-24.11
cd .worktree/backport-352743-to-release-24.11
git switch --create backport-352743-to-release-24.11
git cherry-pick -x 0c1feac497d4c8c9743cca5f7187515ff680a211
```
