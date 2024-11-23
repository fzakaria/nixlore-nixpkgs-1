From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] signal-desktop: move to pkgs/by-name; signal-desktop{x86_64-linux, aarch64-linux, darwin}: 7.33.0 -> 7.34.0; add myself to maintainers
Date: Sat, 23 Nov 2024 19:19:09 +0000
Message-ID: <358187.c2495627007@nixpkgs.nixlore.dev>
In-Reply-To: <358187@nixpkgs.nixlore.dev>
References: <358187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358187#issuecomment-2495627007
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358187-to-release-24.11 origin/release-24.11
cd .worktree/backport-358187-to-release-24.11
git switch --create backport-358187-to-release-24.11
git cherry-pick -x aa57d29b009db388be5ed5f69bd8b379358a0169 04b54626656b590a71077233fcb311cdbb2596e0 14b412b918162e2deb2bf54feab2fd72883cc411 b9a39f9e79ce42430a9c5a7dfad230288551bcf7 3aed0c6941ce8802cf09bd25d6ab048353942365 48f14f0562147ecb9973d3900e4333bd4d16904d f1623a720d9f032914895212f2c256f280694230
```
