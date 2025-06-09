From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: 3.14.0a4 -> 3.14.0a5
Date: Mon, 09 Jun 2025 15:46:21 +0000
Message-ID: <381614.c2956183794@nixpkgs.nixlore.dev>
In-Reply-To: <381614@nixpkgs.nixlore.dev>
References: <381614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381614#issuecomment-2956183794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381614-to-release-24.11 origin/release-24.11
cd .worktree/backport-381614-to-release-24.11
git switch --create backport-381614-to-release-24.11
git cherry-pick -x 58cab06b5e37c39857e74a75a7db567a3cfe7e53
```
