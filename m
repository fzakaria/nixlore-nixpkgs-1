From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.6 -> 0.2.7
Date: Sat, 07 Jun 2025 17:27:56 +0000
Message-ID: <413534.c2952784342@nixpkgs.nixlore.dev>
In-Reply-To: <413534@nixpkgs.nixlore.dev>
References: <413534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413534#issuecomment-2952784342
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-413534-to-release-24.11 origin/release-24.11
cd .worktree/backport-413534-to-release-24.11
git switch --create backport-413534-to-release-24.11
git cherry-pick -x 6333a028bb6813fc84a19ca34f9539630815f9dd
```
