From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_25: 2.25.4 -> 2.25.5
Date: Mon, 27 Jan 2025 13:37:26 +0000
Message-ID: <375825.c2615785607@nixpkgs.nixlore.dev>
In-Reply-To: <375825@nixpkgs.nixlore.dev>
References: <375825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375825#issuecomment-2615785607
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375825-to-release-24.11 origin/release-24.11
cd .worktree/backport-375825-to-release-24.11
git switch --create backport-375825-to-release-24.11
git cherry-pick -x 50610df9b7bb9cf707972261520464f2a49a056f
```
