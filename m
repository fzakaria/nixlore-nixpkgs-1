From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.132.3 -> 1.133.1
Date: Sun, 25 May 2025 23:21:00 +0000
Message-ID: <409815.c2908149759@nixpkgs.nixlore.dev>
In-Reply-To: <409815@nixpkgs.nixlore.dev>
References: <409815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409815#issuecomment-2908149759
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-409815-to-release-24.11 origin/release-24.11
cd .worktree/backport-409815-to-release-24.11
git switch --create backport-409815-to-release-24.11
git cherry-pick -x 951225149718c7596738df85268acc7ac955ce6d
```
