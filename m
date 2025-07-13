From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.94 -> 1.95.1
Date: Sun, 13 Jul 2025 10:46:43 +0000
Message-ID: <423317.c3066962238@nixpkgs.nixlore.dev>
In-Reply-To: <423317@nixpkgs.nixlore.dev>
References: <423317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423317#issuecomment-3066962238
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423317-to-release-25.05 origin/release-25.05
cd .worktree/backport-423317-to-release-25.05
git switch --create backport-423317-to-release-25.05
git cherry-pick -x 69d5f8c674fa8b83b644e404c3814eb58ead6872
```
