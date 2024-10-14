From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-10-12
Date: Mon, 14 Oct 2024 17:11:27 +0000
Message-ID: <348150.c2411815232@nixpkgs.nixlore.dev>
In-Reply-To: <348150@nixpkgs.nixlore.dev>
References: <348150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348150#issuecomment-2411815232
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348150-to-release-24.05 origin/release-24.05
cd .worktree/backport-348150-to-release-24.05
git switch --create backport-348150-to-release-24.05
git cherry-pick -x 35d91eb99212a856f07678647df76132383c9a47 bd50ef4c5a982aeb09dfb102fbf817e8fccbee0c
```
