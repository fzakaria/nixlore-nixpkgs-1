From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: 2.16.0 -> 2.16.1
Date: Sat, 28 Jun 2025 20:44:44 +0000
Message-ID: <420821.c3016023325@nixpkgs.nixlore.dev>
In-Reply-To: <420821@nixpkgs.nixlore.dev>
References: <420821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420821#issuecomment-3016023325
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420821-to-release-25.05 origin/release-25.05
cd .worktree/backport-420821-to-release-25.05
git switch --create backport-420821-to-release-25.05
git cherry-pick -x 6170f497c0d75344df257434447f3b98964275a3
```
