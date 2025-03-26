From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Wed, 26 Mar 2025 12:47:23 +0000
Message-ID: <392832.c2754287264@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2754287264
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392832-to-release-24.11 origin/release-24.11
cd .worktree/backport-392832-to-release-24.11
git switch --create backport-392832-to-release-24.11
git cherry-pick -x c0df86f0ab7460fd64f5789f1b92d189eb16305d e9494dd2232526279f6229d3f1ce3b6da1609cb3 ac543ea035a0d6b3b8dc5187d82a04fc06c78d20
```
