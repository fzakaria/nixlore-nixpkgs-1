From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages.composer: 2.6.6 -> 2.7.1
Date: Tue, 05 Mar 2024 19:40:55 +0000
Message-ID: <288574.c1979505093@nixpkgs.nixlore.dev>
In-Reply-To: <288574@nixpkgs.nixlore.dev>
References: <288574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288574#issuecomment-1979505093
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-288574-to-release-23.11 origin/release-23.11
cd .worktree/backport-288574-to-release-23.11
git switch --create backport-288574-to-release-23.11
git cherry-pick -x 39502e7aa718377973117333caeafa38f5108ae8 cf9e77ef8e6c7b903c7dd5b37d3753c65b3c6a13 bc627a6acad591f05e8b879a9388137859e10855
```
