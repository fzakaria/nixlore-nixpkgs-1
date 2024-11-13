From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox{,-beta,-devedition,-esr-128}-unwrapped: split into separated files
Date: Wed, 13 Nov 2024 18:20:28 +0000
Message-ID: <289404.c2474400281@nixpkgs.nixlore.dev>
In-Reply-To: <289404@nixpkgs.nixlore.dev>
References: <289404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289404#issuecomment-2474400281
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-289404-to-release-24.05 origin/release-24.05
cd .worktree/backport-289404-to-release-24.05
git switch --create backport-289404-to-release-24.05
git cherry-pick -x ea8448c90a43cef53e246ad18e4224c58116f19b
```
