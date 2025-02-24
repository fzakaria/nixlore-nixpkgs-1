From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.12+k3s1 -> 1.29.13+k3s1
Date: Mon, 24 Feb 2025 17:45:02 +0000
Message-ID: <379386.c2679212592@nixpkgs.nixlore.dev>
In-Reply-To: <379386@nixpkgs.nixlore.dev>
References: <379386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379386#issuecomment-2679212592
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379386-to-release-24.11 origin/release-24.11
cd .worktree/backport-379386-to-release-24.11
git switch --create backport-379386-to-release-24.11
git cherry-pick -x 36b022d07d45092b812413e6fe284d6fef7057aa
```
