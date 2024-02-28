From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.oelint-parser: 3.2.2 -> 3.3.1
Date: Wed, 28 Feb 2024 15:51:05 +0000
Message-ID: <291952.c1969279189@nixpkgs.nixlore.dev>
In-Reply-To: <291952@nixpkgs.nixlore.dev>
References: <291952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291952#issuecomment-1969279189
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291952-to-release-23.11 origin/release-23.11
cd .worktree/backport-291952-to-release-23.11
git switch --create backport-291952-to-release-23.11
git cherry-pick -x fa8651ab96c9062382831b0abebf7199a148bde0
```
