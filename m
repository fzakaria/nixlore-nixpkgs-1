From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: 138.0b5 -> 138.0b9
Date: Sat, 31 May 2025 00:40:29 +0000
Message-ID: <400254.c2923827598@nixpkgs.nixlore.dev>
In-Reply-To: <400254@nixpkgs.nixlore.dev>
References: <400254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400254#issuecomment-2923827598
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400254-to-release-24.11 origin/release-24.11
cd .worktree/backport-400254-to-release-24.11
git switch --create backport-400254-to-release-24.11
git cherry-pick -x bfe0eaf4982e718452904e8aa4b8ef9451dd0c90
```
