From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 138.0.1 -> 138.0.3
Date: Tue, 13 May 2025 23:24:54 +0000
Message-ID: <406770.c2878170937@nixpkgs.nixlore.dev>
In-Reply-To: <406770@nixpkgs.nixlore.dev>
References: <406770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406770#issuecomment-2878170937
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406770-to-release-24.11 origin/release-24.11
cd .worktree/backport-406770-to-release-24.11
git switch --create backport-406770-to-release-24.11
git cherry-pick -x e408e2547160eead1390d30305d8ee34780f2689 bb667e2046f0203c1cfae8ccdcb9a2da765802ef
```
