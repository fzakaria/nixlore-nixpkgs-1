From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.16.0 -> 0.16.1
Date: Tue, 24 Dec 2024 14:05:12 +0000
Message-ID: <367879.c2561164896@nixpkgs.nixlore.dev>
In-Reply-To: <367879@nixpkgs.nixlore.dev>
References: <367879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367879#issuecomment-2561164896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367879-to-release-24.11 origin/release-24.11
cd .worktree/backport-367879-to-release-24.11
git switch --create backport-367879-to-release-24.11
git cherry-pick -x a82e8cd23112c13ae75b6f0e6e7764a354de9b45
```
