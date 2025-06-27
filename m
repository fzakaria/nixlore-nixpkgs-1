From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.54.3 -> 15.61.3
Date: Fri, 27 Jun 2025 14:24:28 +0000
Message-ID: <377171.c3013261437@nixpkgs.nixlore.dev>
In-Reply-To: <377171@nixpkgs.nixlore.dev>
References: <377171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377171#issuecomment-3013261437
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377171-to-release-24.11 origin/release-24.11
cd .worktree/backport-377171-to-release-24.11
git switch --create backport-377171-to-release-24.11
git cherry-pick -x 3e21a686e76f8c984cf2230a04823a42f3c22ee1 c10e0eb43ff335c8b0ecddceca288e7551461498 64631fa56e1e7d7d3d7441717ad0f5fa26f8f4d8
```
