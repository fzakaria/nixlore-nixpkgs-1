From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.65.0 -> 1.66.0
Date: Tue, 24 Dec 2024 00:30:28 +0000
Message-ID: <367620.c2560470422@nixpkgs.nixlore.dev>
In-Reply-To: <367620@nixpkgs.nixlore.dev>
References: <367620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367620#issuecomment-2560470422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367620-to-release-24.11 origin/release-24.11
cd .worktree/backport-367620-to-release-24.11
git switch --create backport-367620-to-release-24.11
git cherry-pick -x 8430d0d126b9227e896b39d1f03ab9f6bc5b9b36
```
