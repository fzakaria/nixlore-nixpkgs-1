From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: 1.17.3 -> 1.18.0
Date: Thu, 12 Dec 2024 01:53:05 +0000
Message-ID: <356624.c2537575151@nixpkgs.nixlore.dev>
In-Reply-To: <356624@nixpkgs.nixlore.dev>
References: <356624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356624#issuecomment-2537575151
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356624-to-release-24.11 origin/release-24.11
cd .worktree/backport-356624-to-release-24.11
git switch --create backport-356624-to-release-24.11
git cherry-pick -x b143a809ea1d6ef1a7deb0c3cef895256fc91171
```
