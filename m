From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espflash: 4.0.0 -> 4.0.1
Date: Mon, 07 Jul 2025 15:39:56 +0000
Message-ID: <423233.c3045660712@nixpkgs.nixlore.dev>
In-Reply-To: <423233@nixpkgs.nixlore.dev>
References: <423233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423233#issuecomment-3045660712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423233-to-release-25.05 origin/release-25.05
cd .worktree/backport-423233-to-release-25.05
git switch --create backport-423233-to-release-25.05
git cherry-pick -x 72da41d4a862d5b60c5ffde51bb4288a921dfd43
```
