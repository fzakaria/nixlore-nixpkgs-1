From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pretalx: 2024.1.0 -> 2024.2.0
Date: Tue, 06 Aug 2024 21:03:55 +0000
Message-ID: <332772.c2272149258@nixpkgs.nixlore.dev>
In-Reply-To: <332772@nixpkgs.nixlore.dev>
References: <332772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332772#issuecomment-2272149258
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332772-to-release-24.05 origin/release-24.05
cd .worktree/backport-332772-to-release-24.05
git switch --create backport-332772-to-release-24.05
git cherry-pick -x 45b32e82bdf5706a371f2f7f75ebc798881a614d 950ae73b8366703a01f8ce20c53bad395973500f d2b7130a8eeccad555864206aaed304397f1f0d3 d17feedef7301dca98e7343429c5248f7b7c224e 89e3ce7b75f47769e9dbd5573aa892332d87aa0a dff5dd7d72e52a818e1fe94e0c3245dd0a7b1b70 61d7da10e24f01d409c33c2384ad4811cd27dde3 00013f500137892443c6e3a79fc1a3b6ad4882ef
```
