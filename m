From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vscoq-language-server: 2.2.1 -> 2.2.5
Date: Sat, 17 May 2025 21:01:13 +0000
Message-ID: <404585.c2888582031@nixpkgs.nixlore.dev>
In-Reply-To: <404585@nixpkgs.nixlore.dev>
References: <404585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404585#issuecomment-2888582031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-404585-to-release-25.05 origin/release-25.05
cd .worktree/backport-404585-to-release-25.05
git switch --create backport-404585-to-release-25.05
git cherry-pick -x 6b31da915b51b9abac1ff0ab194834d042ce29fb
```
