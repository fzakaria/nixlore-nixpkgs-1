From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: use nixosTests.k3s as source reference for tests + minimal refactor
Date: Fri, 16 Aug 2024 11:01:25 +0000
Message-ID: <326575.c2293297955@nixpkgs.nixlore.dev>
In-Reply-To: <326575@nixpkgs.nixlore.dev>
References: <326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326575#issuecomment-2293297955
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326575-to-release-24.05 origin/release-24.05
cd .worktree/backport-326575-to-release-24.05
git switch --create backport-326575-to-release-24.05
git cherry-pick -x b298bbfce0151c4b4b35bb902b0ef417d5c61da7 7f82c994bdc3ac2b7385895a69a8729c3fff50b6 4556d198f134719637f0b50e27dd34577255627b e72a3ac6b41a672f1d1c5760b5ee9485e65d3017 e4d5a9864a2102dbbc17adc765fd759db24a6edd e3e012325b3e36b4e6d1df99875cdd16976c208e
```
