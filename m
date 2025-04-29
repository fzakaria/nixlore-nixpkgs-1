From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix `print()` crashing
Date: Tue, 29 Apr 2025 19:32:40 +0000
Message-ID: <402653.c2840025599@nixpkgs.nixlore.dev>
In-Reply-To: <402653@nixpkgs.nixlore.dev>
References: <402653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402653#issuecomment-2840025599
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-402653-to-release-24.11 origin/release-24.11
cd .worktree/backport-402653-to-release-24.11
git switch --create backport-402653-to-release-24.11
git cherry-pick -x 5974f5a0b14671898ea6ac22e91874255e03817c
```
