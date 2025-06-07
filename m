From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_16: 16.5.10 -> 16.5.11
Date: Sat, 07 Jun 2025 14:21:09 +0000
Message-ID: <414507.c2952542668@nixpkgs.nixlore.dev>
In-Reply-To: <414507@nixpkgs.nixlore.dev>
References: <414507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414507#issuecomment-2952542668
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414507-to-release-24.11 origin/release-24.11
cd .worktree/backport-414507-to-release-24.11
git switch --create backport-414507-to-release-24.11
git cherry-pick -x ef984d1859b1ba6d35d5813dba26d59aee22c3c9
```
