From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{devedition,beta}{,-bin}-unwrapped: 140.0b3 -> 140.0b4
Date: Wed, 04 Jun 2025 20:37:53 +0000
Message-ID: <413656.c2941391788@nixpkgs.nixlore.dev>
In-Reply-To: <413656@nixpkgs.nixlore.dev>
References: <413656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413656#issuecomment-2941391788
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-413656-to-release-24.11 origin/release-24.11
cd .worktree/backport-413656-to-release-24.11
git switch --create backport-413656-to-release-24.11
git cherry-pick -x 6451c665db7c9ab5512a50c40229a124abf0eb19 2393f60be3160d761e1702ab281ef0fbf7d89160 96605eadcd28496a9af76a5a290826293b0afb1f 2cb9a14a8724805f56e1736a1ecc85fc6750d365
```
