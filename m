From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network: Fix cycle dependency causing race of netdev and address configuration
Date: Sat, 14 Dec 2024 13:35:35 +0000
Message-ID: <352523.c2543112877@nixpkgs.nixlore.dev>
In-Reply-To: <352523@nixpkgs.nixlore.dev>
References: <352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352523#issuecomment-2543112877
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-352523-to-release-24.11 origin/release-24.11
cd .worktree/backport-352523-to-release-24.11
git switch --create backport-352523-to-release-24.11
git cherry-pick -x 9354d385e2c033e82eb285fec16e6dc771b8a336 8bda6ea01c1aea2e905301e36a1e1bf126ac2ea7
```
