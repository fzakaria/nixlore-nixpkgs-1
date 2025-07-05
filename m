From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-formatter: 15.6.5 -> 15.6.6
Date: Sat, 05 Jul 2025 15:04:26 +0000
Message-ID: <422244.c3039072140@nixpkgs.nixlore.dev>
In-Reply-To: <422244@nixpkgs.nixlore.dev>
References: <422244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422244#issuecomment-3039072140
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422244-to-release-25.05 origin/release-25.05
cd .worktree/backport-422244-to-release-25.05
git switch --create backport-422244-to-release-25.05
git cherry-pick -x 2b6bfe2339fe8814aa0f6ab25535f6a94068ddcd
```
