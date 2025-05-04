From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-downloader: 0.12.20 -> 0.12.21
Date: Sun, 04 May 2025 17:26:23 +0000
Message-ID: <368478.c2849327398@nixpkgs.nixlore.dev>
In-Reply-To: <368478@nixpkgs.nixlore.dev>
References: <368478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368478#issuecomment-2849327398
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368478-to-release-24.11 origin/release-24.11
cd .worktree/backport-368478-to-release-24.11
git switch --create backport-368478-to-release-24.11
git cherry-pick -x ffdef4e57d05edd679bea021e12aaa19cb81f007
```
