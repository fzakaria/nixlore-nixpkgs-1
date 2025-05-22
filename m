From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bind: 9.20.8 -> 9.20.9
Date: Thu, 22 May 2025 01:13:40 +0000
Message-ID: <409445.c2899625731@nixpkgs.nixlore.dev>
In-Reply-To: <409445@nixpkgs.nixlore.dev>
References: <409445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409445#issuecomment-2899625731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409445-to-release-25.05 origin/release-25.05
cd .worktree/backport-409445-to-release-25.05
git switch --create backport-409445-to-release-25.05
git cherry-pick -x 135f8cb73cc6ecb3c49c08f01247ba62af920347 7f5b661595acb758b20f768471714a7d2c97676e a3e38960d1b85fa1e0bff5e9eb0eb8ff6e63add0
```
