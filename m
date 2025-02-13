From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.internetarchive: 5.2.0 -> 5.2.1
Date: Thu, 13 Feb 2025 18:53:07 +0000
Message-ID: <381643.c2657462753@nixpkgs.nixlore.dev>
In-Reply-To: <381643@nixpkgs.nixlore.dev>
References: <381643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381643#issuecomment-2657462753
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381643-to-release-24.11 origin/release-24.11
cd .worktree/backport-381643-to-release-24.11
git switch --create backport-381643-to-release-24.11
git cherry-pick -x 03122787a2a9adad7ce14c5addd31211b60f3def
```
