From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.7.1 -> 17.8.0
Date: Mon, 27 Jan 2025 11:46:57 +0000
Message-ID: <375660.c2615542002@nixpkgs.nixlore.dev>
In-Reply-To: <375660@nixpkgs.nixlore.dev>
References: <375660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375660#issuecomment-2615542002
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375660-to-release-24.11 origin/release-24.11
cd .worktree/backport-375660-to-release-24.11
git switch --create backport-375660-to-release-24.11
git cherry-pick -x 19542fb4f7cb653963dd1977219cd2cad9dca58a
```
