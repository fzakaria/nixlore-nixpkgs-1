From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_classic{,_ttf,_image,_mixer}: drop
Date: Wed, 21 May 2025 08:21:19 +0000
Message-ID: <409013.c2897048419@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013#issuecomment-2897048419
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409013-to-release-25.05 origin/release-25.05
cd .worktree/backport-409013-to-release-25.05
git switch --create backport-409013-to-release-25.05
git cherry-pick -x 39693262f5b495b28fce7dc7f3e0d805e1ff2c51 9bf188c26a19eab893ef861d808837f459960c1a 5d67c9920787e018cd6ac8ba2155bed4e638b607 3e7b6edf80792a107a6a7bbb10f931c3ff03f450 67081ee1ba2492f5d985d221e6ed81380ecd1a03
```
