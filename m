From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.sel:_0.5.0_=E2=86=92_0.6.0?=
Date: Thu, 13 Feb 2025 13:34:11 +0000
Message-ID: <381736.c2656618138@nixpkgs.nixlore.dev>
In-Reply-To: <381736@nixpkgs.nixlore.dev>
References: <381736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381736#issuecomment-2656618138
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381736-to-release-24.11 origin/release-24.11
cd .worktree/backport-381736-to-release-24.11
git switch --create backport-381736-to-release-24.11
git cherry-pick -x 3411a4ae3b2769f41d22ab45e88ff306c72b24a8
```
