From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Tue, 18 Mar 2025 19:22:41 +0000
Message-ID: <390220.c2734474859@nixpkgs.nixlore.dev>
In-Reply-To: <390220@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#issuecomment-2734474859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390220-to-release-24.11 origin/release-24.11
cd .worktree/backport-390220-to-release-24.11
git switch --create backport-390220-to-release-24.11
git cherry-pick -x 8646ca52f36862cdac42eb1347d6e3e3ff55e83f db40ae162ddd6f8b5e0dd6d1f84c64ae9528a596 362e56fc5670dab6bc8eb45b13c6c6955f1ae0e5 fa65f09a8fc40308d226e3ab5a23516d8a1d601d 0dd2d4feae4008539ee65e17c590e99c6508b028
```
