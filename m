From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: 3.14.0a5 -> 3.14.0a6
Date: Mon, 09 Jun 2025 15:41:30 +0000
Message-ID: <390161.c2956171791@nixpkgs.nixlore.dev>
In-Reply-To: <390161@nixpkgs.nixlore.dev>
References: <390161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390161#issuecomment-2956171791
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390161-to-release-24.11 origin/release-24.11
cd .worktree/backport-390161-to-release-24.11
git switch --create backport-390161-to-release-24.11
git cherry-pick -x 684efdc40c524c4d4a7aaff59b3b014575253f7e
```
