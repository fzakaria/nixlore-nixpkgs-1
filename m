From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-container-registry: Update maintainers
Date: Thu, 24 Apr 2025 10:42:19 +0000
Message-ID: <401350.c2827161078@nixpkgs.nixlore.dev>
In-Reply-To: <401350@nixpkgs.nixlore.dev>
References: <401350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401350#issuecomment-2827161078
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401350-to-release-24.11 origin/release-24.11
cd .worktree/backport-401350-to-release-24.11
git switch --create backport-401350-to-release-24.11
git cherry-pick -x e5480e62cc8df0c8550beef547c9b4597b585330
```
