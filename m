From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "ci: Update pinned Nixpkgs"
Date: Thu, 10 Apr 2025 16:56:38 +0000
Message-ID: <397738.c2794545409@nixpkgs.nixlore.dev>
In-Reply-To: <397738@nixpkgs.nixlore.dev>
References: <397738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397738#issuecomment-2794545409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397738-to-release-24.11 origin/release-24.11
cd .worktree/backport-397738-to-release-24.11
git switch --create backport-397738-to-release-24.11
git cherry-pick -x ffe6651ecebfd667b69fe69043a653d36536d5d7
```
