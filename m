From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.17.2 -> 3.17.3
Date: Wed, 09 Apr 2025 23:34:13 +0000
Message-ID: <397460.c2791194409@nixpkgs.nixlore.dev>
In-Reply-To: <397460@nixpkgs.nixlore.dev>
References: <397460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397460#issuecomment-2791194409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397460-to-release-24.11 origin/release-24.11
cd .worktree/backport-397460-to-release-24.11
git switch --create backport-397460-to-release-24.11
git cherry-pick -x ed48a54489393c0aae71d50a3bfafb1a2af17a47
```
