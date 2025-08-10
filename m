From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] velocity: 3.4.0-unstable-2025-06-11 -> 3.4.0-unstable-2025-08-02
Date: Sun, 10 Aug 2025 12:09:25 +0000
Message-ID: <419229.c3172583272@nixpkgs.nixlore.dev>
In-Reply-To: <419229@nixpkgs.nixlore.dev>
References: <419229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419229#issuecomment-3172583272
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419229-to-release-25.05 origin/release-25.05
cd .worktree/backport-419229-to-release-25.05
git switch --create backport-419229-to-release-25.05
git cherry-pick -x 4999e4345a2707d93e6ac2f69055b5cb9a2e5cc3 608f260609b01ecd11d9b76e1f8194d34501dce8
```
