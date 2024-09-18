From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-serve: Make test reusable and expose linked `nix` in `passthru`
Date: Wed, 18 Sep 2024 14:18:38 +0000
Message-ID: <342778.c2358608445@nixpkgs.nixlore.dev>
In-Reply-To: <342778@nixpkgs.nixlore.dev>
References: <342778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342778#issuecomment-2358608445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342778-to-release-24.05 origin/release-24.05
cd .worktree/backport-342778-to-release-24.05
git switch --create backport-342778-to-release-24.05
git cherry-pick -x 30620e773694286ce59910474a76356bd83dc79f 504bb13273e32beff557bd948a20b605ed2093f4
```
