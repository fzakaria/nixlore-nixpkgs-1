From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.tlpdb.nix: escape special characters in short description
Date: Sun, 15 Dec 2024 18:49:10 +0000
Message-ID: <365181.c2544000833@nixpkgs.nixlore.dev>
In-Reply-To: <365181@nixpkgs.nixlore.dev>
References: <365181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365181#issuecomment-2544000833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365181-to-release-24.11 origin/release-24.11
cd .worktree/backport-365181-to-release-24.11
git switch --create backport-365181-to-release-24.11
git cherry-pick -x 09bd9f1e596e5d7c8ffc265ef1b93787b6d6ed95
```
