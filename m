From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] COSMIC Theme Bundles
Date: Fri, 11 Dec 2026 16:53:34 +0000
Message-ID: <600449.c7627857386@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449#issuecomment-7627857386
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-600449-to-release-26.11 origin/release-26.11
cd .worktree/backport-600449-to-release-26.11
git switch --create backport-600449-to-release-26.11
git cherry-pick -x bf44c55cc1a9768986536214daf03a73c8adcf51 98778ba66847456b39ec891f628c76843ba20551 52368505697553f4fee0722f9055681561eff6b1 6ce8b8c3ebf697e53016432b9f8e0723c08ba1ca
```
