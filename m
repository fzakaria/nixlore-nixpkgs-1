From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Format
Date: Mon, 23 Dec 2024 13:14:48 +0000
Message-ID: <367327.c2559691961@nixpkgs.nixlore.dev>
In-Reply-To: <367327@nixpkgs.nixlore.dev>
References: <367327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367327#issuecomment-2559691961
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367327-to-release-24.11 origin/release-24.11
cd .worktree/backport-367327-to-release-24.11
git switch --create backport-367327-to-release-24.11
git cherry-pick -x 10f638291737725eeafa36cb1f31704f42c73fc4
```
