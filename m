From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zcbor: 0.8.0 -> 0.8.1
Date: Wed, 31 Jan 2024 07:21:18 +0000
Message-ID: <284745.c1918527462@nixpkgs.nixlore.dev>
In-Reply-To: <284745@nixpkgs.nixlore.dev>
References: <284745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284745#issuecomment-1918527462
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284745-to-release-23.11 origin/release-23.11
cd .worktree/backport-284745-to-release-23.11
git switch --create backport-284745-to-release-23.11
git cherry-pick -x fb0a4f312d9ec15263e6dabc741ef68ee3179a64
```
