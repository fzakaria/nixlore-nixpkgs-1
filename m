From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: bump all versions
Date: Tue, 07 Jan 2025 18:17:54 +0000
Message-ID: <371793.c2575949830@nixpkgs.nixlore.dev>
In-Reply-To: <371793@nixpkgs.nixlore.dev>
References: <371793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371793#issuecomment-2575949830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371793-to-release-24.11 origin/release-24.11
cd .worktree/backport-371793-to-release-24.11
git switch --create backport-371793-to-release-24.11
git cherry-pick -x 4193ef177a52e30f87ab97273cb7160921d2f5ea
```
