From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic-unwrapped: 2.15.2 -> 2.16.0
Date: Mon, 03 Mar 2025 14:13:38 +0000
Message-ID: <386424.c2694533915@nixpkgs.nixlore.dev>
In-Reply-To: <386424@nixpkgs.nixlore.dev>
References: <386424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386424#issuecomment-2694533915
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386424-to-release-24.11 origin/release-24.11
cd .worktree/backport-386424-to-release-24.11
git switch --create backport-386424-to-release-24.11
git cherry-pick -x ba128c818e19cd6ff27ec6219f6eb6d1939e4eab 0a1cb045b175fea881b40c4aab9205b7fbed9104
```
