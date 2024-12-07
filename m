From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 131.0.6778.85 -> 131.0.6778.108
Date: Sat, 07 Dec 2024 15:53:51 +0000
Message-ID: <362451.c2525221307@nixpkgs.nixlore.dev>
In-Reply-To: <362451@nixpkgs.nixlore.dev>
References: <362451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362451#issuecomment-2525221307
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362451-to-release-24.11 origin/release-24.11
cd .worktree/backport-362451-to-release-24.11
git switch --create backport-362451-to-release-24.11
git cherry-pick -x 7354b62568e2bc4f1152a28fdc7eea07f4e2c3b3
```
