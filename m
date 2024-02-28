From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow streaming layered containers with non-root Nix store
Date: Wed, 28 Feb 2024 02:47:47 +0000
Message-ID: <282886.c1968092354@nixpkgs.nixlore.dev>
In-Reply-To: <282886@nixpkgs.nixlore.dev>
References: <282886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282886#issuecomment-1968092354
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282886-to-release-23.11 origin/release-23.11
cd .worktree/backport-282886-to-release-23.11
git switch --create backport-282886-to-release-23.11
git cherry-pick -x 0ec13cdb905f4428d9f008f2d99b4bd62e6fff67 2697d34603c9bdf7b6b1728ece7c72efdb4872a4 7799f4695b71829971694a5cfad54afefe5a87be b2f19980dbe86e2c8e19877035e8a1753636a72c 4733b52c6ba492d5aae6292c236f2f472cdcad0b
```
