From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-embedcpp: init
Date: Sat, 09 Mar 2024 22:34:28 +0000
Message-ID: <292988.c1986998161@nixpkgs.nixlore.dev>
In-Reply-To: <292988@nixpkgs.nixlore.dev>
References: <292988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292988#issuecomment-1986998161
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292988-to-release-23.11 origin/release-23.11
cd .worktree/backport-292988-to-release-23.11
git switch --create backport-292988-to-release-23.11
git cherry-pick -x defaef87868c35816d71c2b8b1ab8874f85ea513
```
