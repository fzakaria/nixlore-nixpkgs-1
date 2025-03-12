From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton9-25 -> GE-Proton9-26
Date: Wed, 12 Mar 2025 18:57:51 +0000
Message-ID: <389192.c2718831682@nixpkgs.nixlore.dev>
In-Reply-To: <389192@nixpkgs.nixlore.dev>
References: <389192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389192#issuecomment-2718831682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389192-to-release-24.11 origin/release-24.11
cd .worktree/backport-389192-to-release-24.11
git switch --create backport-389192-to-release-24.11
git cherry-pick -x 7a6724678f6b5739c745740304cbc4bdb1bfcadc
```
