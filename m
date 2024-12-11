From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: 23 -> 24
Date: Wed, 11 Dec 2024 14:37:15 +0000
Message-ID: <363360.c2536178374@nixpkgs.nixlore.dev>
In-Reply-To: <363360@nixpkgs.nixlore.dev>
References: <363360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363360#issuecomment-2536178374
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363360-to-release-24.05 origin/release-24.05
cd .worktree/backport-363360-to-release-24.05
git switch --create backport-363360-to-release-24.05
git cherry-pick -x 61dfad04c48226d78f00e2c3a12ff32a7423b39c 339a3006ecd6bee1abc41dbe9aca28151b616794 c45b460d606f8ed56555a9fecfc9eae600f52f95
```
