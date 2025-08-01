From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Fri, 01 Aug 2025 11:29:08 +0000
Message-ID: <357480.c3144254111@nixpkgs.nixlore.dev>
In-Reply-To: <357480@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#issuecomment-3144254111
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-357480-to-release-25.05 origin/release-25.05
cd .worktree/backport-357480-to-release-25.05
git switch --create backport-357480-to-release-25.05
git cherry-pick -x 05df896b8d40067852bae8ccc86346a2053889f1 3eeb7ad06ae14a2ab58399d5e9ef0c693096a474
```
