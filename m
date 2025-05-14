From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton9-27 -> GE-Proton10-1
Date: Wed, 14 May 2025 21:08:32 +0000
Message-ID: <407047.c2881582555@nixpkgs.nixlore.dev>
In-Reply-To: <407047@nixpkgs.nixlore.dev>
References: <407047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407047#issuecomment-2881582555
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407047-to-release-24.11 origin/release-24.11
cd .worktree/backport-407047-to-release-24.11
git switch --create backport-407047-to-release-24.11
git cherry-pick -x ca052270242a811fe38588087ab003ac1ad7d79c
```
