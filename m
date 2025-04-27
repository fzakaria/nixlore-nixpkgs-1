From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin-unwrapped: 138.0b8 -> 138.0b9
Date: Sun, 27 Apr 2025 13:55:11 +0000
Message-ID: <401966.c2833471585@nixpkgs.nixlore.dev>
In-Reply-To: <401966@nixpkgs.nixlore.dev>
References: <401966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401966#issuecomment-2833471585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401966-to-release-24.11 origin/release-24.11
cd .worktree/backport-401966-to-release-24.11
git switch --create backport-401966-to-release-24.11
git cherry-pick -x 3eb5836634772851e73690e2092327cfb714f8e5
```
