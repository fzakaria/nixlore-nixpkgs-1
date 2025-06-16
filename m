From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumatools: drop
Date: Mon, 16 Jun 2025 08:20:19 +0000
Message-ID: <417017.c2975546720@nixpkgs.nixlore.dev>
In-Reply-To: <417017@nixpkgs.nixlore.dev>
References: <417017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417017#issuecomment-2975546720
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417017-to-release-25.05 origin/release-25.05
cd .worktree/backport-417017-to-release-25.05
git switch --create backport-417017-to-release-25.05
git cherry-pick -x 6f20f07dd704c4a83e8c236e51c04e2f1a05d6db
```
