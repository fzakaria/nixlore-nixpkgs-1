From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: remove obsolete parameters
Date: Sun, 05 May 2024 17:57:09 +0000
Message-ID: <309337.c2094894227@nixpkgs.nixlore.dev>
In-Reply-To: <309337@nixpkgs.nixlore.dev>
References: <309337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309337#issuecomment-2094894227
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-309337-to-release-23.11 origin/release-23.11
cd .worktree/backport-309337-to-release-23.11
git switch --create backport-309337-to-release-23.11
git cherry-pick -x 4d2dad358df590e20da10b9b13d863f8b2c279d7
```
