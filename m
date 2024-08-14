From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 128.0.3-2 -> 129.0-1
Date: Wed, 14 Aug 2024 13:34:33 +0000
Message-ID: <334501.c2288768178@nixpkgs.nixlore.dev>
In-Reply-To: <334501@nixpkgs.nixlore.dev>
References: <334501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334501#issuecomment-2288768178
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334501-to-release-24.05 origin/release-24.05
cd .worktree/backport-334501-to-release-24.05
git switch --create backport-334501-to-release-24.05
git cherry-pick -x 1a3ca53c77934545dc5f87e7a5b2873f01266b5b
```
