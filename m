From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Linux kernels 2025-05-19
Date: Tue, 20 May 2025 15:04:23 +0000
Message-ID: <408709.c2894766974@nixpkgs.nixlore.dev>
In-Reply-To: <408709@nixpkgs.nixlore.dev>
References: <408709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408709#issuecomment-2894766974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408709-to-release-24.11 origin/release-24.11
cd .worktree/backport-408709-to-release-24.11
git switch --create backport-408709-to-release-24.11
git cherry-pick -x 26b82c99abd1487c34bafe46115c6624a9de9833 c3c0061572f64c40b0eb5d150d18c30ec20a0341 9641b16352943ac119756dd0b044f8422134a07c 61fbc69aef690e0f2569614bd2c7f4a5d0ea666a b6208691c09a6c527e3462ea8667eef81b5db913 5ff58f53b60dd7aa70e3e022662793de32e22115 af90fa1c5e6e1786da4c9c236b03c5b5ce50bd20 993fa0f2556968c587d517841bd5945c930224da cbdbb6ea17d9ab909f45846754750b3260ca4943 c44b873ebcf912085b0c1d95a88eb838e0ccfc7e da5df08f081c61ddab032554815a12fd47a62331 0154bc329ff2d2c1e41daafaf5cc3f64bf9b0dfd 28ea08fde964003d2ac8b6e796f98c7f3bc23ead 43bfaecca6ba600c7fe457030c961ac9d3c110ea
```
