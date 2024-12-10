From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.9 -> 0.8.10
Date: Tue, 10 Dec 2024 07:59:24 +0000
Message-ID: <363721.c2530719341@nixpkgs.nixlore.dev>
In-Reply-To: <363721@nixpkgs.nixlore.dev>
References: <363721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363721#issuecomment-2530719341
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363721-to-release-24.11 origin/release-24.11
cd .worktree/backport-363721-to-release-24.11
git switch --create backport-363721-to-release-24.11
git cherry-pick -x 787e9af16340b35d656f18f5be23ffcb290c7eee
```
