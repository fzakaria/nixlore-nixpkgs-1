From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.3.2 -> 3.3.3
Date: Tue, 04 Feb 2025 10:11:01 +0000
Message-ID: <379294.c2633441274@nixpkgs.nixlore.dev>
In-Reply-To: <379294@nixpkgs.nixlore.dev>
References: <379294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379294#issuecomment-2633441274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379294-to-release-24.11 origin/release-24.11
cd .worktree/backport-379294-to-release-24.11
git switch --create backport-379294-to-release-24.11
git cherry-pick -x e5e4bdce665e01c0fcd17ff4e9032d384b94a4a2
```
