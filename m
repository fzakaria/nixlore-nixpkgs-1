From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 138.0b9 -> 139.0b3
Date: Tue, 06 May 2025 20:09:02 +0000
Message-ID: <404298.c2855821089@nixpkgs.nixlore.dev>
In-Reply-To: <404298@nixpkgs.nixlore.dev>
References: <404298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404298#issuecomment-2855821089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404298-to-release-24.11 origin/release-24.11
cd .worktree/backport-404298-to-release-24.11
git switch --create backport-404298-to-release-24.11
git cherry-pick -x 2b66c5399d4c48eb8060005cc993a9e6c4baf550
```
