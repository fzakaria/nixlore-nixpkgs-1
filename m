From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 7.0.3495.27 -> 7.0.3495.29
Date: Sat, 18 Jan 2025 11:55:21 +0000
Message-ID: <373156.c2599686830@nixpkgs.nixlore.dev>
In-Reply-To: <373156@nixpkgs.nixlore.dev>
References: <373156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373156#issuecomment-2599686830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373156-to-release-24.11 origin/release-24.11
cd .worktree/backport-373156-to-release-24.11
git switch --create backport-373156-to-release-24.11
git cherry-pick -x 6e7de8c242e82e5f6149833b354c65975bbdf4b9
```
