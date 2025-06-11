From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: 137.0.7151.56 -> 137.0.7151.72
Date: Wed, 11 Jun 2025 12:58:00 +0000
Message-ID: <415840.c2962603651@nixpkgs.nixlore.dev>
In-Reply-To: <415840@nixpkgs.nixlore.dev>
References: <415840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415840#issuecomment-2962603651
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415840-to-release-24.11 origin/release-24.11
cd .worktree/backport-415840-to-release-24.11
git switch --create backport-415840-to-release-24.11
git cherry-pick -x a91c10f29aa01ce3b4f28ff7eaea94d470a93ccb
```
