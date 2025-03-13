From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: use of the API endpoint only when fetching tarball
Date: Thu, 13 Mar 2025 11:03:12 +0000
Message-ID: <388166.c2720852927@nixpkgs.nixlore.dev>
In-Reply-To: <388166@nixpkgs.nixlore.dev>
References: <388166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388166#issuecomment-2720852927
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388166-to-release-24.11 origin/release-24.11
cd .worktree/backport-388166-to-release-24.11
git switch --create backport-388166-to-release-24.11
git cherry-pick -x f19cf904b182573a060aae063c9b0af88a198efe
```
