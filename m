From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickjs-ng: 0.9.0 -> 0.10.0
Date: Thu, 15 May 2025 22:30:40 +0000
Message-ID: <403511.c2885193509@nixpkgs.nixlore.dev>
In-Reply-To: <403511@nixpkgs.nixlore.dev>
References: <403511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403511#issuecomment-2885193509
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-403511-to-release-24.11 origin/release-24.11
cd .worktree/backport-403511-to-release-24.11
git switch --create backport-403511-to-release-24.11
git cherry-pick -x aeffc6318358f5a2f579923916aab1d9d7c7c706
```
