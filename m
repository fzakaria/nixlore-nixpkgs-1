From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.26.0 -> 0.26.1
Date: Fri, 06 Jun 2025 17:04:09 +0000
Message-ID: <414539.c2949894751@nixpkgs.nixlore.dev>
In-Reply-To: <414539@nixpkgs.nixlore.dev>
References: <414539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414539#issuecomment-2949894751
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414539-to-release-24.11 origin/release-24.11
cd .worktree/backport-414539-to-release-24.11
git switch --create backport-414539-to-release-24.11
git cherry-pick -x 59527f5170a5009246de3dbb1bd3df5acd2e0ee2
```
