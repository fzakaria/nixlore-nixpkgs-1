From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.19 -> 2.11.21
Date: Tue, 17 Dec 2024 11:10:26 +0000
Message-ID: <365820.c2548172691@nixpkgs.nixlore.dev>
In-Reply-To: <365820@nixpkgs.nixlore.dev>
References: <365820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365820#issuecomment-2548172691
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365820-to-release-24.11 origin/release-24.11
cd .worktree/backport-365820-to-release-24.11
git switch --create backport-365820-to-release-24.11
git cherry-pick -x beaebc0e1f418c0a85341e341f20d389252f8926
```
