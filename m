From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libknot: 3.4.6 -> 3.4.7
Date: Wed, 11 Jun 2025 13:53:52 +0000
Message-ID: <415764.c2962879028@nixpkgs.nixlore.dev>
In-Reply-To: <415764@nixpkgs.nixlore.dev>
References: <415764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415764#issuecomment-2962879028
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415764-to-release-24.11 origin/release-24.11
cd .worktree/backport-415764-to-release-24.11
git switch --create backport-415764-to-release-24.11
git cherry-pick -x 204248deff971a2f55f8db058064953d534eb5af 8b2d5c1f94ccd6ce1e43b32c40ce72394f16e069
```
