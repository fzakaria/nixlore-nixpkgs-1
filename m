From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toot: 0.47.0 -> 0.47.1
Date: Mon, 09 Dec 2024 13:32:15 +0000
Message-ID: <363457.c2527966585@nixpkgs.nixlore.dev>
In-Reply-To: <363457@nixpkgs.nixlore.dev>
References: <363457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363457#issuecomment-2527966585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363457-to-release-24.05 origin/release-24.05
cd .worktree/backport-363457-to-release-24.05
git switch --create backport-363457-to-release-24.05
git cherry-pick -x ab45bc5c01732c45eaf9a0788036c0c836e2001c
```
