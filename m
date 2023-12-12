From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.97.0 -> 1.98.0
Date: Tue, 12 Dec 2023 19:33:59 +0000
Message-ID: <273801.c1852681589@nixpkgs.nixlore.dev>
In-Reply-To: <273801@nixpkgs.nixlore.dev>
References: <273801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273801#issuecomment-1852681589
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-273801-to-release-23.05 origin/release-23.05
cd .worktree/backport-273801-to-release-23.05
git switch --create backport-273801-to-release-23.05
git cherry-pick -x 5c640240561a332b97eb20121d098fb0146efe18
```
