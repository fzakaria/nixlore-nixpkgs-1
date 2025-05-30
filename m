From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_21.0.0-unstable-2025-05-18_?= =?utf-8?q?->_21.0.0-unstable-2025-=E2=80=A6?=
Date: Fri, 30 May 2025 23:12:43 +0000
Message-ID: <411015.c2923698658@nixpkgs.nixlore.dev>
In-Reply-To: <411015@nixpkgs.nixlore.dev>
References: <411015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411015#issuecomment-2923698658
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411015-to-release-25.05 origin/release-25.05
cd .worktree/backport-411015-to-release-25.05
git switch --create backport-411015-to-release-25.05
git cherry-pick -x c579bdd6d57b214c6b89c46b5b15e22b83ca7f9e
```
