From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 2.1.0 -> 2.2.0
Date: Fri, 09 Feb 2024 21:16:29 +0000
Message-ID: <285199.c1936614501@nixpkgs.nixlore.dev>
In-Reply-To: <285199@nixpkgs.nixlore.dev>
References: <285199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285199#issuecomment-1936614501
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285199-to-release-23.11 origin/release-23.11
cd .worktree/backport-285199-to-release-23.11
git switch --create backport-285199-to-release-23.11
git cherry-pick -x ffa28e91a7dfbe9bec33cf8d3ef388823664cee6
```
