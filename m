From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: 9.0.0 -> 9.1.0
Date: Wed, 05 Mar 2025 16:02:25 +0000
Message-ID: <361648.c2701384421@nixpkgs.nixlore.dev>
In-Reply-To: <361648@nixpkgs.nixlore.dev>
References: <361648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361648#issuecomment-2701384421
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361648-to-release-24.11 origin/release-24.11
cd .worktree/backport-361648-to-release-24.11
git switch --create backport-361648-to-release-24.11
git cherry-pick -x fa3126fe26dfa50ae18727bc3521dd9c172a8260
```
