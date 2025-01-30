From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.12.1 -> 1.12.2
Date: Thu, 30 Jan 2025 10:34:57 +0000
Message-ID: <377468.c2624111642@nixpkgs.nixlore.dev>
In-Reply-To: <377468@nixpkgs.nixlore.dev>
References: <377468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377468#issuecomment-2624111642
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377468-to-release-24.11 origin/release-24.11
cd .worktree/backport-377468-to-release-24.11
git switch --create backport-377468-to-release-24.11
git cherry-pick -x ca840a01ced92c13606cb28a68bdc2f367452f9f
```
