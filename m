From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.23.7 -> 1.23.8
Date: Tue, 13 May 2025 23:40:30 +0000
Message-ID: <406754.c2878192142@nixpkgs.nixlore.dev>
In-Reply-To: <406754@nixpkgs.nixlore.dev>
References: <406754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406754#issuecomment-2878192142
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406754-to-release-24.11 origin/release-24.11
cd .worktree/backport-406754-to-release-24.11
git switch --create backport-406754-to-release-24.11
git cherry-pick -x 77241388c5d10fa03091236fed490ba24b08efdb
```
