From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.29.0 -> 1.29.1
Date: Sun, 09 Mar 2025 23:15:46 +0000
Message-ID: <388286.c2709123328@nixpkgs.nixlore.dev>
In-Reply-To: <388286@nixpkgs.nixlore.dev>
References: <388286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388286#issuecomment-2709123328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388286-to-release-24.11 origin/release-24.11
cd .worktree/backport-388286-to-release-24.11
git switch --create backport-388286-to-release-24.11
git cherry-pick -x c83e584fafd673158287dd9c0b655f686096c5ba
```
