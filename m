From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check-maintainers-sorted: drop and replace with keep-sorted
Date: Tue, 06 May 2025 19:45:05 +0000
Message-ID: <404725.c2855756858@nixpkgs.nixlore.dev>
In-Reply-To: <404725@nixpkgs.nixlore.dev>
References: <404725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404725#issuecomment-2855756858
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404725-to-release-24.11 origin/release-24.11
cd .worktree/backport-404725-to-release-24.11
git switch --create backport-404725-to-release-24.11
git cherry-pick -x 224de839f1473399e894f1d11fc2b98bb4a14a59 d74522fef072c0155ca7ccf270c6ba888c302b99
```
