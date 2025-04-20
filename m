From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Sun, 20 Apr 2025 23:18:10 +0000
Message-ID: <394797.c2817384120@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2817384120
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394797-to-release-24.11 origin/release-24.11
cd .worktree/backport-394797-to-release-24.11
git switch --create backport-394797-to-release-24.11
git cherry-pick -x 650eb613e64c49b538b0edece0742ae658971d1f e2b2bc4033e3c9927fb4cbd482b374ad52d0ee18 a71ef34c0905a4d73e011865e6aba3332419f985 e5306ea0aee8477d965c3650d4c3794d3beac5b1 0173b12099009aa1dbb28f3b5086c338a0b5d8a2
```
