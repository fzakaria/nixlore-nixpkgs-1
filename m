From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: 0.9.15 -> 0.9.16
Date: Tue, 14 Jan 2025 19:00:05 +0000
Message-ID: <373058.c2590885798@nixpkgs.nixlore.dev>
In-Reply-To: <373058@nixpkgs.nixlore.dev>
References: <373058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373058#issuecomment-2590885798
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373058-to-release-24.11 origin/release-24.11
cd .worktree/backport-373058-to-release-24.11
git switch --create backport-373058-to-release-24.11
git cherry-pick -x 01aa1e3212b6995b163f1be702974a419c7ed7dc
```
