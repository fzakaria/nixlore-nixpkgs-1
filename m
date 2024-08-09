From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 20:54:25 +0000
Message-ID: <332229.c2278743514@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278743514
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332229-to-release-24.05 origin/release-24.05
cd .worktree/backport-332229-to-release-24.05
git switch --create backport-332229-to-release-24.05
git cherry-pick -x dc77c81ef96259becaaa1cb7682919683b249256 9b47cd16eaba3f517db44769e3311c7911917d38
```
