From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.23.1 -> 2025.118.151840
Date: Tue, 21 Jan 2025 13:02:28 +0000
Message-ID: <375153.c2604677856@nixpkgs.nixlore.dev>
In-Reply-To: <375153@nixpkgs.nixlore.dev>
References: <375153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375153#issuecomment-2604677856
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375153-to-release-24.11 origin/release-24.11
cd .worktree/backport-375153-to-release-24.11
git switch --create backport-375153-to-release-24.11
git cherry-pick -x d1431a523caa47be8f67bcb6f17ac2badacbfbef bbc455519f7c8a5c22fc903bc72042d4c24cf256
```
