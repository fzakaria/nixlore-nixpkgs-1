From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernel updates for 2025-05-23
Date: Sun, 25 May 2025 00:58:15 +0000
Message-ID: <410317.c2907534897@nixpkgs.nixlore.dev>
In-Reply-To: <410317@nixpkgs.nixlore.dev>
References: <410317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410317#issuecomment-2907534897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-410317-to-release-24.11 origin/release-24.11
cd .worktree/backport-410317-to-release-24.11
git switch --create backport-410317-to-release-24.11
git cherry-pick -x f49642dccc26790506173ad72af67d1faff77c09 35ab705fff6f4c1b2dca0125347db3d80b358e62 ddde68fb87909d89f57196ac33f00498670a56b8 39e8a0516816f96f35f9d0b139b11a9dd9c460a1 f07903a00be7a017533534318a53ae982e719f4c 6dfe996ec1e246e173b73194a8be0533bf982663 b061acba4cedb739faa773ffe001d38af088333d
```
