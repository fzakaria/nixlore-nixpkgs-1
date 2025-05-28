From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{devedition,beta}{,-bin}-unwrapped: {138.0b9,138.0b4,139.0b4,139.0b3} -> 140.0b2
Date: Wed, 28 May 2025 18:02:08 +0000
Message-ID: <411815.c2917175621@nixpkgs.nixlore.dev>
In-Reply-To: <411815@nixpkgs.nixlore.dev>
References: <411815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411815#issuecomment-2917175621
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411815-to-release-24.11 origin/release-24.11
cd .worktree/backport-411815-to-release-24.11
git switch --create backport-411815-to-release-24.11
git cherry-pick -x 0ffe03a91899a323965ee52c74de9268e2114fd1 b831f39f79b62fd9c3f0d9c1a7f62be6bf2f7787 dcab281674561967203dbb92e20cb969236b5473 04ecd4150d37ecb90bbe2cb90f0ee78e9cbf4f8f
```
