From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fractal: 11.1 -> 11.2
Date: Fri, 13 Jun 2025 12:29:13 +0000
Message-ID: <415912.c2970241888@nixpkgs.nixlore.dev>
In-Reply-To: <415912@nixpkgs.nixlore.dev>
References: <415912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415912#issuecomment-2970241888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415912-to-release-25.05 origin/release-25.05
cd .worktree/backport-415912-to-release-25.05
git switch --create backport-415912-to-release-25.05
git cherry-pick -x 16098eb53eefb2d9d4e46c309bc6f9447fb535c1 48d6ed970c0481a0b75a096e2e165a2fb4f98d58 c755f940520f19f02dbe1fb724e9c60d6173254c
```
