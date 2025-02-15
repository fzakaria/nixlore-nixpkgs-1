From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.10.0 -> 1.10.1
Date: Sat, 15 Feb 2025 13:27:31 +0000
Message-ID: <378965.c2660926023@nixpkgs.nixlore.dev>
In-Reply-To: <378965@nixpkgs.nixlore.dev>
References: <378965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378965#issuecomment-2660926023
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378965-to-release-24.11 origin/release-24.11
cd .worktree/backport-378965-to-release-24.11
git switch --create backport-378965-to-release-24.11
git cherry-pick -x affd866de9e9cbe7c2028a2e103b41f9eed19baa
```
