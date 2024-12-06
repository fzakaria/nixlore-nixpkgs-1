From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knot-dns: 3.4.2 -> 3.4.3
Date: Fri, 06 Dec 2024 16:39:00 +0000
Message-ID: <362403.c2523701031@nixpkgs.nixlore.dev>
In-Reply-To: <362403@nixpkgs.nixlore.dev>
References: <362403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362403#issuecomment-2523701031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362403-to-release-24.11 origin/release-24.11
cd .worktree/backport-362403-to-release-24.11
git switch --create backport-362403-to-release-24.11
git cherry-pick -x c14b69704a9ebe5b0e26d9e2d439dc48d5a00d36 32890ed46eafb32a1d8df9ca7353905c317a6c85 f1c12935ad8f17f54d9db8139560d50ff6500020 deb0f4238b313b4a01c8fd8cb2429797cba3d7f5
```
