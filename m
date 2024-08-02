From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nc4nix: 0-unstable-2024-03-01 -> 0-unstable-2024-08-01
Date: Fri, 02 Aug 2024 08:04:30 +0000
Message-ID: <331507.c2264810100@nixpkgs.nixlore.dev>
In-Reply-To: <331507@nixpkgs.nixlore.dev>
References: <331507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331507#issuecomment-2264810100
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331507-to-release-24.05 origin/release-24.05
cd .worktree/backport-331507-to-release-24.05
git switch --create backport-331507-to-release-24.05
git cherry-pick -x 1ad15c918a99581f285f447956fa6e099ea0a889 b8a80e15e5a952b85322ab742d9dc823e9c800b3 73eb537d17631266173c86d40af040c325c79498 2c1d58e90c06d14674c59f7813023b4b71494b32 5c812046c3b38d1c4775fed2e116e0b4537be800
```
