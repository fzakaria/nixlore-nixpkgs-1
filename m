From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove rane as maintainer and member of Xen team
Date: Wed, 04 Dec 2024 15:31:48 +0000
Message-ID: <356074.c2517789533@nixpkgs.nixlore.dev>
In-Reply-To: <356074@nixpkgs.nixlore.dev>
References: <356074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356074#issuecomment-2517789533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356074-to-release-24.11 origin/release-24.11
cd .worktree/backport-356074-to-release-24.11
git switch --create backport-356074-to-release-24.11
git cherry-pick -x f3ce448f60f2116ac3316648a956463565da222b
```
