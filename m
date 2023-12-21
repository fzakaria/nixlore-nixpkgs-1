From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernels 2023-12-20
Date: Thu, 21 Dec 2023 02:05:38 +0000
Message-ID: <275670.c1865374478@nixpkgs.nixlore.dev>
In-Reply-To: <275670@nixpkgs.nixlore.dev>
References: <275670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275670#issuecomment-1865374478
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-275670-to-release-23.05 origin/release-23.05
cd .worktree/backport-275670-to-release-23.05
git switch --create backport-275670-to-release-23.05
git cherry-pick -x 627158b1c9ce99a57479b7da24ba5f2eca030627 f5b0d443580f7df7037ef160b29e77fa79a60558 b909f817cddc78f8922c4c241692a6f48550b920 32e35d09e38d952a40238b000c4aacdce7b24c28 803f9dc0588621ddd0b11d48443e4120f1691d56 d2df37e211d21db71b34e97085ec00ae36c90e08 0e0566d0be5e54590414fb1ddd22919e236580ac
```
