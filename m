From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-pagetoc: 0.1.9 -> 0.2.0
Date: Wed, 01 May 2024 15:45:44 +0000
Message-ID: <308144.c2088658917@nixpkgs.nixlore.dev>
In-Reply-To: <308144@nixpkgs.nixlore.dev>
References: <308144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308144#issuecomment-2088658917
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-308144-to-release-23.11 origin/release-23.11
cd .worktree/backport-308144-to-release-23.11
git switch --create backport-308144-to-release-23.11
git cherry-pick -x 4c97fdfc13a11145cd2e9813526b08b31cc50323
```
