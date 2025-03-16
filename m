From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: 0-unstable-2024-04-22 -> 0-unstable-2025-03-15
Date: Sun, 16 Mar 2025 08:56:31 +0000
Message-ID: <390129.c2727274670@nixpkgs.nixlore.dev>
In-Reply-To: <390129@nixpkgs.nixlore.dev>
References: <390129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390129#issuecomment-2727274670
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390129-to-release-24.11 origin/release-24.11
cd .worktree/backport-390129-to-release-24.11
git switch --create backport-390129-to-release-24.11
git cherry-pick -x 68a0a7a9a78c3c1257130df7d5a043059ec25c90
```
