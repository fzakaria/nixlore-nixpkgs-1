From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.26.0 -> 0.26.1
Date: Sat, 12 Dec 2026 06:56:39 +0000
Message-ID: <601106.c7646788015@nixpkgs.nixlore.dev>
In-Reply-To: <601106@nixpkgs.nixlore.dev>
References: <601106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601106#issuecomment-7646788015
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-601106-to-release-26.05 origin/release-26.05
cd .worktree/backport-601106-to-release-26.05
git switch --create backport-601106-to-release-26.05
git cherry-pick -x 083e58a4484b87266624e578192a7315f3bf4565
```
